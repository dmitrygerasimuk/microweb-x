 /*
 * zlib-deflate-nostdlib
 *
 * Copyright 2021 Daniel Friesel
 *
 * SPDX-License-Identifier: BSD-2-Clause
 */

#include "inflate.h"

/*
 * The compressed input data.
 */
unsigned char *deflate_input_now;
unsigned char *deflate_input_end;
uint8_t deflate_input_streaming;
deflate_input_callback_t deflate_input_callback;
void *deflate_input_user_data;
uint32_t deflate_bit_buffer;
uint8_t deflate_bit_count;
int8_t deflate_input_error;

/*
 * The decompressed output stream.
 */
unsigned char *deflate_output_now;
unsigned char *deflate_output_end;
uint32_t deflate_output_count;
uint8_t deflate_output_streaming;
unsigned char *deflate_history;
uint16_t deflate_history_pos;
deflate_output_callback_t deflate_output_callback;
void *deflate_output_user_data;
uint8_t deflate_output_yield_requested;

#ifdef DEFLATE_WITH_LUT
uint16_t *deflate_resume_ll_codes;
uint16_t *deflate_resume_d_codes;
#else
uint8_t *deflate_resume_ll_lengths;
uint16_t deflate_resume_ll_size;
uint8_t *deflate_resume_d_lengths;
uint8_t deflate_resume_d_size;
#endif
uint8_t deflate_resume_huffman;
uint8_t deflate_resume_is_final;

/*
 * The current bit offset in the input stream, if any.
 *
 * Deflate streams are read from least to most significant bit.
 */
uint8_t deflate_bit_offset = 0;

/*
 * Base lengths for length codes.
 */
uint16_t const deflate_length_offsets[] = {
	3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 23, 27, 31, 35, 43, 51, 59,
	67, 83, 99, 115, 131, 163, 195, 227, 258
};

/*
 * Extra bits for length codes.
 */
uint8_t const deflate_length_bits[] = {
	0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4,
	5, 5, 5, 5, 0
};

/*
 * Base distances for distance codes.
 */
uint16_t const deflate_distance_offsets[] = {
	1, 2, 3, 4, 5, 7, 9, 13, 17, 25, 33, 49, 65, 97, 129, 193, 257, 385,
	513, 769, 1025, 1537, 2049, 3073, 4097, 6145, 8193, 12289, 16385, 24577
};

/*
 * Extra bits for distance codes.
 */
uint8_t const deflate_distance_bits[] = {
	0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10,
	10, 11, 11, 12, 12, 13, 13
};

/*
 * Code length code order for dynamic Huffman blocks.
 */
uint8_t const deflate_hclen_index[] = {
	16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15
};

/*
 * Reverse bits in one byte.
 * Used to avoid per-bit reversing in the Huffman hot path.
 */
static uint8_t const deflate_rev8[256] = {
	0x00,0x80,0x40,0xc0,0x20,0xa0,0x60,0xe0,
	0x10,0x90,0x50,0xd0,0x30,0xb0,0x70,0xf0,
	0x08,0x88,0x48,0xc8,0x28,0xa8,0x68,0xe8,
	0x18,0x98,0x58,0xd8,0x38,0xb8,0x78,0xf8,
	0x04,0x84,0x44,0xc4,0x24,0xa4,0x64,0xe4,
	0x14,0x94,0x54,0xd4,0x34,0xb4,0x74,0xf4,
	0x0c,0x8c,0x4c,0xcc,0x2c,0xac,0x6c,0xec,
	0x1c,0x9c,0x5c,0xdc,0x3c,0xbc,0x7c,0xfc,
	0x02,0x82,0x42,0xc2,0x22,0xa2,0x62,0xe2,
	0x12,0x92,0x52,0xd2,0x32,0xb2,0x72,0xf2,
	0x0a,0x8a,0x4a,0xca,0x2a,0xaa,0x6a,0xea,
	0x1a,0x9a,0x5a,0xda,0x3a,0xba,0x7a,0xfa,
	0x06,0x86,0x46,0xc6,0x26,0xa6,0x66,0xe6,
	0x16,0x96,0x56,0xd6,0x36,0xb6,0x76,0xf6,
	0x0e,0x8e,0x4e,0xce,0x2e,0xae,0x6e,0xee,
	0x1e,0x9e,0x5e,0xde,0x3e,0xbe,0x7e,0xfe,
	0x01,0x81,0x41,0xc1,0x21,0xa1,0x61,0xe1,
	0x11,0x91,0x51,0xd1,0x31,0xb1,0x71,0xf1,
	0x09,0x89,0x49,0xc9,0x29,0xa9,0x69,0xe9,
	0x19,0x99,0x59,0xd9,0x39,0xb9,0x79,0xf9,
	0x05,0x85,0x45,0xc5,0x25,0xa5,0x65,0xe5,
	0x15,0x95,0x55,0xd5,0x35,0xb5,0x75,0xf5,
	0x0d,0x8d,0x4d,0xcd,0x2d,0xad,0x6d,0xed,
	0x1d,0x9d,0x5d,0xdd,0x3d,0xbd,0x7d,0xfd,
	0x03,0x83,0x43,0xc3,0x23,0xa3,0x63,0xe3,
	0x13,0x93,0x53,0xd3,0x33,0xb3,0x73,0xf3,
	0x0b,0x8b,0x4b,0xcb,0x2b,0xab,0x6b,0xeb,
	0x1b,0x9b,0x5b,0xdb,0x3b,0xbb,0x7b,0xfb,
	0x07,0x87,0x47,0xc7,0x27,0xa7,0x67,0xe7,
	0x17,0x97,0x57,0xd7,0x37,0xb7,0x77,0xf7,
	0x0f,0x8f,0x4f,0xcf,0x2f,0xaf,0x6f,0xef,
	0x1f,0x9f,0x5f,0xdf,0x3f,0xbf,0x7f,0xff
};

/*
 * Code lengths of the code length alphabet.
 */
uint8_t deflate_hc_lengths[19];

/*
 * Code lengths of literal/length and distance alphabets.
 * Up to 288 literal/length codes + up to 30 distance codes.
 */
uint8_t deflate_lld_lengths[318];

#ifdef DEFLATE_WITH_LUT
uint16_t deflate_ll_codes[288];
uint16_t deflate_d_codes[30];
#endif

/*
 * Bit length counts and next code entries for Literal/Length alphabet.
 */
uint8_t deflate_bl_count_ll[16];
uint16_t deflate_next_code_ll[16];

/*
 * Bit length counts and next code entries for Distance alphabet.
 */
uint8_t deflate_bl_count_d[16];
uint16_t deflate_next_code_d[16];

static uint16_t deflate_reverse16(uint16_t word)
{
	return ((uint16_t)deflate_rev8[word & 0xff] << 8) |
		(uint16_t)deflate_rev8[word >> 8];
}

static uint16_t deflate_bitmask(uint8_t bit_count)
{
	return (1 << bit_count) - 1;
}

static int16_t deflate_read_input_byte()
{
	int value;

	if (deflate_input_streaming) {
		value = deflate_input_callback(deflate_input_user_data);
		if (value < 0) {
			return DEFLATE_ERR_INPUT_LENGTH;
		}

		return value & 0xff;
	}

	if (deflate_input_now >= deflate_input_end) {
		return DEFLATE_ERR_INPUT_LENGTH;
	}

	return *(deflate_input_now++);
}

static int8_t deflate_ensure_bits(uint8_t num_bits)
{
	int16_t value;

	while (deflate_bit_count < num_bits) {
		value = deflate_read_input_byte();
		if (value < 0) {
			deflate_input_error = (int8_t)value;
			return deflate_input_error;
		}

		deflate_bit_buffer |= ((uint32_t)(uint8_t)value << deflate_bit_count);
		deflate_bit_count += 8;
	}

	return 0;
}

static void deflate_drop_bits(uint8_t num_bits)
{
	deflate_bit_buffer >>= num_bits;
	deflate_bit_count -= num_bits;
	deflate_bit_offset = deflate_bit_count & 7;
}

static uint16_t deflate_get_word()
{
	if (deflate_ensure_bits(16) < 0) {
		return 0;
	}

	return (uint16_t)(deflate_bit_buffer & 0xffff);
}

static uint16_t deflate_get_bits(uint8_t num_bits)
{
	uint16_t ret;

	if (deflate_ensure_bits(num_bits) < 0) {
		return 0;
	}

	ret = (uint16_t)(deflate_bit_buffer & deflate_bitmask(num_bits));
	deflate_drop_bits(num_bits);
	return ret;
}

static void deflate_align_byte()
{
	uint8_t discard_bits;

	discard_bits = deflate_bit_count & 7;
	if (discard_bits) {
		deflate_drop_bits(discard_bits);
	}
}

static int16_t deflate_get_aligned_byte()
{
	int16_t value;

	if (deflate_bit_count >= 8) {
		value = (int16_t)(deflate_bit_buffer & 0xff);
		deflate_drop_bits(8);
		return value;
	}

	return deflate_read_input_byte();
}

static int8_t deflate_emit_byte(uint8_t value)
{
	if (deflate_output_streaming) {
		int callback_result;

		deflate_history[deflate_history_pos] = value;
		deflate_history_pos = (deflate_history_pos + 1) & (DEFLATE_HISTORY_SIZE - 1);
		deflate_output_count++;

		callback_result = deflate_output_callback(value, deflate_output_user_data);
		if (callback_result == DEFLATE_ERR_AGAIN) {
			deflate_output_yield_requested = 1;
			return 0;
		}
		if (callback_result < 0) {
			return (int8_t)callback_result;
		}
		if (callback_result) {
			return DEFLATE_ERR_OUTPUT_CALLBACK;
		}

		return 0;
	}

	if (deflate_output_now == deflate_output_end) {
		return DEFLATE_ERR_OUTPUT_LENGTH;
	}

	*deflate_output_now = value;
	deflate_output_now++;
	deflate_output_count++;
	return 0;
}

#ifdef DEFLATE_WITH_LUT
static void deflate_build_alphabet(uint8_t *lengths, uint16_t size,
				   uint8_t *bl_count, uint16_t *next_code,
				   uint16_t *codes)
#else
static void deflate_build_alphabet(uint8_t *lengths, uint16_t size,
				   uint8_t *bl_count, uint16_t *next_code)
#endif
{
	uint16_t i;
	uint16_t code;
	uint16_t max_len;
#ifdef DEFLATE_WITH_LUT
	uint8_t j;
#endif

	code = 0;
	max_len = 0;

	for (i = 0; i < 16; i++) {
		bl_count[i] = 0;
		next_code[i] = 0;
	}

	for (i = 0; i < size; i++) {
		if (lengths[i]) {
			bl_count[lengths[i]]++;
		}
		if (lengths[i] > max_len) {
			max_len = lengths[i];
		}
	}

	for (i = 1; i <= max_len; i++) {
		code = (code + bl_count[i - 1]) << 1;
		next_code[i] = code;
	}

#ifdef DEFLATE_WITH_LUT
	code = 0;
	for (j = 1; j <= max_len; j++) {
		for (i = 0; i < size; i++) {
			if (lengths[i] == j) {
				codes[code++] = i;
			}
		}
	}
#endif
}

#ifdef DEFLATE_WITH_LUT
static uint16_t deflate_huff(uint16_t *codes,
			     uint8_t *bl_count, uint16_t *next_code)
#else
/*
 * This function trades speed for low memory requirements.
 */
static uint16_t deflate_huff(uint8_t *lengths, uint16_t size,
			     uint8_t *bl_count, uint16_t *next_code)
#endif
{
	uint16_t next_word;
	uint16_t rev_word;
	uint8_t num_bits;
	uint16_t next_bits;
	uint16_t len_pos;
	uint16_t cur_pos;
	uint16_t i;
#ifdef DEFLATE_WITH_LUT
	uint16_t code;
#endif

	next_word = deflate_get_word();
	rev_word = deflate_reverse16(next_word);

#ifdef DEFLATE_WITH_LUT
	code = 0;
#endif

	for (num_bits = 1; num_bits < 16; num_bits++) {
		next_bits = rev_word >> (16 - num_bits);

		if (bl_count[num_bits] &&
		    next_bits >= next_code[num_bits] &&
		    next_bits < next_code[num_bits] + bl_count[num_bits]) {

			deflate_drop_bits(num_bits);

#ifdef DEFLATE_WITH_LUT
			return codes[code + (next_bits - next_code[num_bits])];
#else
			len_pos = next_bits;
			cur_pos = next_code[num_bits];

			for (i = 0; i < size; i++) {
				if (lengths[i] == num_bits) {
					if (cur_pos == len_pos) {
						return i;
					}
					cur_pos++;
				}
			}
#endif
		} else {
#ifdef DEFLATE_WITH_LUT
			code += bl_count[num_bits];
#endif
		}
	}

	return 65535;
}

#ifdef DEFLATE_WITH_LUT
static int8_t deflate_huffman(uint16_t *ll_codes, uint16_t *d_codes)
#else
static int8_t deflate_huffman(uint8_t *ll_lengths, uint16_t ll_size,
			      uint8_t *d_lengths, uint8_t d_size)
#endif
{
	uint16_t code;
	uint16_t dcode;
	uint16_t dist_val;
	uint16_t len_val;
	uint8_t extra_bits;

	while (1) {
#ifdef DEFLATE_WITH_LUT
		code = deflate_huff(ll_codes, deflate_bl_count_ll,
				    deflate_next_code_ll);
#else
		code = deflate_huff(ll_lengths, ll_size, deflate_bl_count_ll,
				    deflate_next_code_ll);
#endif

		if (code < 256) {
			int8_t emit_ret;

			emit_ret = deflate_emit_byte((uint8_t)code);
			if (emit_ret < 0) {
				return emit_ret;
			}
		} else if (code == 256) {
			return 0;
		} else if (code == 65535) {
			return DEFLATE_ERR_HUFFMAN;
		} else if (code > 285) {
			return DEFLATE_ERR_HUFFMAN;
		} else {
			len_val = deflate_length_offsets[code - 257];
			extra_bits = deflate_length_bits[code - 257];

			if (extra_bits) {
				len_val += deflate_get_bits(extra_bits);
			}

#ifdef DEFLATE_WITH_LUT
			dcode = deflate_huff(d_codes, deflate_bl_count_d,
					     deflate_next_code_d);
#else
			dcode = deflate_huff(d_lengths, d_size, deflate_bl_count_d,
					     deflate_next_code_d);
#endif

			if (dcode >= 30) {
				return DEFLATE_ERR_HUFFMAN;
			}

			dist_val = deflate_distance_offsets[dcode];
			extra_bits = deflate_distance_bits[dcode];

			if (extra_bits) {
				dist_val += deflate_get_bits(extra_bits);
			}

			while (len_val--) {
				uint8_t value;
				int8_t emit_ret;

				if (deflate_output_streaming) {
					if ((uint32_t)dist_val > deflate_output_count) {
						return DEFLATE_ERR_HUFFMAN;
					}

					value = deflate_history[(deflate_history_pos - dist_val) & (DEFLATE_HISTORY_SIZE - 1)];
				} else {
					/*
					 * Keep original byte-by-byte output check.
					 * Do not precheck pointer ranges here: in 16-bit DOS large model
					 * pointer arithmetic/comparison near segment limits can be risky.
					 */
					value = *(deflate_output_now - dist_val);
				}

				emit_ret = deflate_emit_byte(value);
				if (emit_ret < 0) {
					return emit_ret;
				}
			}
		}

		if (deflate_input_error < 0) {
			return deflate_input_error;
		}
		if (deflate_output_yield_requested) {
			return DEFLATE_ERR_AGAIN;
		}
	}
}

#ifdef DEFLATE_WITH_LUT
static int8_t deflate_continue_huffman()
{
	int8_t ret;

	ret = deflate_huffman(deflate_resume_ll_codes, deflate_resume_d_codes);
	if (ret != DEFLATE_ERR_AGAIN) {
		deflate_resume_huffman = 0;
	}
	return ret;
}

static int8_t deflate_start_huffman(uint16_t *ll_codes, uint16_t *d_codes,
		uint8_t is_final)
{
	deflate_resume_ll_codes = ll_codes;
	deflate_resume_d_codes = d_codes;
	deflate_resume_is_final = is_final;
	deflate_resume_huffman = 1;
	return deflate_continue_huffman();
}
#else
static int8_t deflate_continue_huffman()
{
	int8_t ret;

	ret = deflate_huffman(deflate_resume_ll_lengths, deflate_resume_ll_size,
		deflate_resume_d_lengths, deflate_resume_d_size);
	if (ret != DEFLATE_ERR_AGAIN) {
		deflate_resume_huffman = 0;
	}
	return ret;
}

static int8_t deflate_start_huffman(uint8_t *ll_lengths, uint16_t ll_size,
		uint8_t *d_lengths, uint8_t d_size, uint8_t is_final)
{
	deflate_resume_ll_lengths = ll_lengths;
	deflate_resume_ll_size = ll_size;
	deflate_resume_d_lengths = d_lengths;
	deflate_resume_d_size = d_size;
	deflate_resume_is_final = is_final;
	deflate_resume_huffman = 1;
	return deflate_continue_huffman();
}
#endif

static int8_t deflate_uncompressed()
{
	uint16_t len;
	uint16_t nlen;
	uint16_t i;
	int16_t b0;
	int16_t b1;
	int16_t b2;
	int16_t b3;
	int16_t value;

	deflate_align_byte();

	b0 = deflate_get_aligned_byte();
	b1 = deflate_get_aligned_byte();
	b2 = deflate_get_aligned_byte();
	b3 = deflate_get_aligned_byte();

	if (b0 < 0 || b1 < 0 || b2 < 0 || b3 < 0) {
		return DEFLATE_ERR_INPUT_LENGTH;
	}

	len = ((uint16_t)(uint8_t)b1 << 8) + (uint8_t)b0;
	nlen = ((uint16_t)(uint8_t)b3 << 8) + (uint8_t)b2;

	/*
	 * Stored-block LEN/NLEN check.
	 * NLEN must be one's complement of LEN.
	 */
	if ((uint16_t)(len ^ nlen) != 0xffff) {
		return DEFLATE_ERR_NLEN;
	}

	if (deflate_output_streaming) {
		for (i = 0; i < len; i++) {
			int8_t emit_ret;

			value = deflate_get_aligned_byte();
			if (value < 0) {
				return DEFLATE_ERR_INPUT_LENGTH;
			}

			emit_ret = deflate_emit_byte((uint8_t)value);
			if (emit_ret < 0) {
				return emit_ret;
			}
		}

		return 0;
	}

	if (deflate_output_now + len > deflate_output_end) {
		return DEFLATE_ERR_OUTPUT_LENGTH;
	}

	for (i = 0; i < len; i++) {
		int8_t emit_ret;

		value = deflate_get_aligned_byte();
		if (value < 0) {
			return DEFLATE_ERR_INPUT_LENGTH;
		}

		emit_ret = deflate_emit_byte((uint8_t)value);
		if (emit_ret < 0) {
			return emit_ret;
		}
	}

	return 0;
}

static int8_t deflate_static_huffman(uint8_t is_final)
{
	uint16_t i;

	for (i = 0; i <= 143; i++) {
		deflate_lld_lengths[i] = 8;
	}
	for (i = 144; i <= 255; i++) {
		deflate_lld_lengths[i] = 9;
	}
	for (i = 256; i <= 279; i++) {
		deflate_lld_lengths[i] = 7;
	}
	for (i = 280; i <= 287; i++) {
		deflate_lld_lengths[i] = 8;
	}
	for (i = 288; i <= 288 + 29; i++) {
		deflate_lld_lengths[i] = 5;
	}

#ifdef DEFLATE_WITH_LUT
	deflate_build_alphabet(deflate_lld_lengths, 288,
			       deflate_bl_count_ll, deflate_next_code_ll,
			       deflate_ll_codes);
	deflate_build_alphabet(deflate_lld_lengths + 288, 29,
			       deflate_bl_count_d, deflate_next_code_d,
			       deflate_d_codes);

	return deflate_start_huffman(deflate_ll_codes, deflate_d_codes, is_final);
#else
	deflate_build_alphabet(deflate_lld_lengths, 288,
			       deflate_bl_count_ll, deflate_next_code_ll);
	deflate_build_alphabet(deflate_lld_lengths + 288, 29,
			       deflate_bl_count_d, deflate_next_code_d);

	return deflate_start_huffman(deflate_lld_lengths, 288,
			       deflate_lld_lengths + 288, 29, is_final);
#endif
}

static int8_t deflate_dynamic_huffman(uint8_t is_final)
{
	uint8_t i;
	uint16_t items_processed;
	uint16_t total_items;
	uint16_t hlit;
	uint8_t hdist;
	uint8_t hclen;
	uint16_t code;
	uint8_t copy_count;
	uint8_t null_count;

	hlit = 257 + deflate_get_bits(5);
	hdist = 1 + deflate_get_bits(5);
	hclen = 4 + deflate_get_bits(4);

	total_items = hlit + hdist;

	for (i = 0; i < hclen; i++) {
		deflate_hc_lengths[deflate_hclen_index[i]] =
			(uint8_t)deflate_get_bits(3);
	}

	for (i = hclen; i < sizeof(deflate_hc_lengths); i++) {
		deflate_hc_lengths[deflate_hclen_index[i]] = 0;
	}

#ifdef DEFLATE_WITH_LUT
	deflate_build_alphabet(deflate_hc_lengths,
			       sizeof(deflate_hc_lengths),
			       deflate_bl_count_ll, deflate_next_code_ll,
			       deflate_ll_codes);
#else
	deflate_build_alphabet(deflate_hc_lengths,
			       sizeof(deflate_hc_lengths),
			       deflate_bl_count_ll, deflate_next_code_ll);
#endif

	items_processed = 0;

	while (items_processed < total_items) {
#ifdef DEFLATE_WITH_LUT
		code = deflate_huff(deflate_ll_codes,
				    deflate_bl_count_ll,
				    deflate_next_code_ll);
#else
		code = deflate_huff(deflate_hc_lengths,
				    sizeof(deflate_hc_lengths),
				    deflate_bl_count_ll,
				    deflate_next_code_ll);
#endif

		if (code == 65535) {
			return DEFLATE_ERR_HUFFMAN;
		}

		if (code == 16) {
			if (items_processed == 0) {
				return DEFLATE_ERR_HUFFMAN;
			}

			copy_count = 3 + (uint8_t)deflate_get_bits(2);

			if (items_processed + copy_count > total_items) {
				return DEFLATE_ERR_HUFFMAN;
			}

			for (i = 0; i < copy_count; i++) {
				deflate_lld_lengths[items_processed] =
					deflate_lld_lengths[items_processed - 1];
				items_processed++;
			}
		} else if (code == 17) {
			null_count = 3 + (uint8_t)deflate_get_bits(3);

			if (items_processed + null_count > total_items) {
				return DEFLATE_ERR_HUFFMAN;
			}

			for (i = 0; i < null_count; i++) {
				deflate_lld_lengths[items_processed] = 0;
				items_processed++;
			}
		} else if (code == 18) {
			null_count = 11 + (uint8_t)deflate_get_bits(7);

			if (items_processed + null_count > total_items) {
				return DEFLATE_ERR_HUFFMAN;
			}

			for (i = 0; i < null_count; i++) {
				deflate_lld_lengths[items_processed] = 0;
				items_processed++;
			}
		} else if (code <= 15) {
			deflate_lld_lengths[items_processed] = (uint8_t)code;
			items_processed++;
		} else {
			return DEFLATE_ERR_HUFFMAN;
		}
	}

#ifdef DEFLATE_WITH_LUT
	deflate_build_alphabet(deflate_lld_lengths, hlit,
			       deflate_bl_count_ll, deflate_next_code_ll,
			       deflate_ll_codes);
	deflate_build_alphabet(deflate_lld_lengths + hlit, hdist,
			       deflate_bl_count_d, deflate_next_code_d,
			       deflate_d_codes);

	return deflate_start_huffman(deflate_ll_codes, deflate_d_codes, is_final);
#else
	deflate_build_alphabet(deflate_lld_lengths, hlit,
			       deflate_bl_count_ll, deflate_next_code_ll);
	deflate_build_alphabet(deflate_lld_lengths + hlit, hdist,
			       deflate_bl_count_d, deflate_next_code_d);

	return deflate_start_huffman(deflate_lld_lengths, hlit,
			       deflate_lld_lengths + hlit, hdist, is_final);
#endif
}

static int32_t deflate_process_blocks()
{
	uint8_t block_type;
	uint8_t is_final;
	int8_t ret;

	while (1) {
		if (deflate_resume_huffman) {
			is_final = deflate_resume_is_final;
			ret = deflate_continue_huffman();
			if (ret == DEFLATE_ERR_AGAIN) {
				return ret;
			}
			if (ret < 0) {
				return ret;
			}
			if (is_final) {
				return (int32_t)deflate_output_count;
			}
			continue;
		}

		block_type = (uint8_t)deflate_get_bits(3);
		if (deflate_input_error < 0) {
			return deflate_input_error;
		}

		is_final = block_type & 0x01;

		block_type >>= 1;

		switch (block_type) {
		case 0:
			ret = deflate_uncompressed();
			break;
		case 1:
			ret = deflate_static_huffman(is_final);
			break;
		case 2:
			ret = deflate_dynamic_huffman(is_final);
			break;
		default:
			return DEFLATE_ERR_BLOCK;
		}

		if (ret == DEFLATE_ERR_AGAIN) {
			return ret;
		}
		if (ret < 0) {
			return ret;
		}

		if (is_final) {
			return (int32_t)deflate_output_count;
		}
	}
}

int32_t inflate(unsigned char *input_buf, uint16_t input_len,
		unsigned char *output_buf, uint16_t output_len)
{
	deflate_input_now = input_buf;
	deflate_input_end = input_buf + input_len;
	deflate_input_streaming = 0;
	deflate_input_callback = 0;
	deflate_input_user_data = 0;
	deflate_bit_buffer = 0;
	deflate_bit_count = 0;
	deflate_input_error = 0;
	deflate_bit_offset = 0;

	deflate_output_now = output_buf;
	deflate_output_end = output_buf + output_len;
	deflate_output_count = 0;
	deflate_output_streaming = 0;
	deflate_history = 0;
	deflate_history_pos = 0;
	deflate_output_callback = 0;
	deflate_output_user_data = 0;
	deflate_output_yield_requested = 0;
	deflate_resume_huffman = 0;
	deflate_resume_is_final = 0;

	return deflate_process_blocks();
}

static int32_t inflate_stream_io(deflate_input_callback_t input_callback,
		void *input_user_data, unsigned char *history_buf,
		deflate_output_callback_t output_callback, void *output_user_data)
{
	if (!input_callback || !history_buf || !output_callback) {
		return DEFLATE_ERR_OUTPUT_CALLBACK;
	}

	deflate_input_now = 0;
	deflate_input_end = 0;
	deflate_input_streaming = 1;
	deflate_input_callback = input_callback;
	deflate_input_user_data = input_user_data;
	deflate_bit_buffer = 0;
	deflate_bit_count = 0;
	deflate_input_error = 0;
	deflate_bit_offset = 0;

	deflate_output_now = 0;
	deflate_output_end = 0;
	deflate_output_count = 0;
	deflate_output_streaming = 1;
	deflate_history = history_buf;
	deflate_history_pos = 0;
	deflate_output_callback = output_callback;
	deflate_output_user_data = output_user_data;
	deflate_output_yield_requested = 0;
	deflate_resume_huffman = 0;
	deflate_resume_is_final = 0;

	return deflate_process_blocks();
}

int32_t inflate_stream_io_continue(void)
{
	deflate_output_yield_requested = 0;
	return deflate_process_blocks();
}

int32_t inflate_zlib(unsigned char *input_buf, uint16_t input_len,
		     unsigned char *output_buf, uint16_t output_len)
{
	uint8_t zlib_method;
	uint8_t zlib_flags;
	int32_t ret;

	if (input_len < 4) {
		return DEFLATE_ERR_INPUT_LENGTH;
	}

	zlib_method = input_buf[0] & 0x0f;
	zlib_flags = input_buf[1];

	if (zlib_method != 8) {
		return DEFLATE_ERR_METHOD;
	}

	if (zlib_flags & 0x20) {
		return DEFLATE_ERR_FDICT;
	}

	if ((((uint16_t)input_buf[0] << 8) | input_buf[1]) % 31) {
		return DEFLATE_ERR_FCHECK;
	}

	ret = inflate(input_buf + 2, input_len - 2, output_buf, output_len);

#ifdef DEFLATE_CHECKSUM
	if (ret >= 0) {
		uint16_t deflate_s1;
		uint16_t deflate_s2;

		deflate_s1 = 1;
		deflate_s2 = 0;

		deflate_output_end = deflate_output_now;

		for (deflate_output_now = output_buf;
		     deflate_output_now < deflate_output_end;
		     deflate_output_now++) {
			deflate_s1 =
				((uint32_t)deflate_s1 +
				 (uint32_t)(*deflate_output_now)) % 65521;
			deflate_s2 =
				((uint32_t)deflate_s2 +
				 (uint32_t)deflate_s1) % 65521;
		}

		if (deflate_bit_offset) {
			deflate_input_now++;
		}

		if ((deflate_s2 !=
		     (((uint16_t)deflate_input_now[0] << 8) |
		      (uint16_t)deflate_input_now[1]))
		    || (deflate_s1 !=
			(((uint16_t)deflate_input_now[2] << 8) |
			 (uint16_t)deflate_input_now[3]))) {
			return DEFLATE_ERR_CHECKSUM;
		}
	}
#endif

	return ret;
}

int32_t inflate_zlib_stream_io(deflate_input_callback_t input_callback,
		void *input_user_data, unsigned char *history_buf,
		deflate_output_callback_t output_callback, void *output_user_data)
{
	int zlib_header0;
	int zlib_header1;
	uint8_t zlib_method;
	uint8_t zlib_flags;

	if (!input_callback) {
		return DEFLATE_ERR_INPUT_LENGTH;
	}

	zlib_header0 = input_callback(input_user_data);
	zlib_header1 = input_callback(input_user_data);

	if (zlib_header0 < 0 || zlib_header1 < 0) {
		return DEFLATE_ERR_INPUT_LENGTH;
	}

	zlib_method = (uint8_t)zlib_header0 & 0x0f;
	zlib_flags = (uint8_t)zlib_header1;

	if (zlib_method != 8) {
		return DEFLATE_ERR_METHOD;
	}

	if (zlib_flags & 0x20) {
		return DEFLATE_ERR_FDICT;
	}

	if (((((uint16_t)(uint8_t)zlib_header0) << 8) | (uint8_t)zlib_header1) % 31) {
		return DEFLATE_ERR_FCHECK;
	}

	return inflate_stream_io(input_callback, input_user_data, history_buf,
		output_callback, output_user_data);
}
