/*
 * zlib-deflate-nostdlib
 *
 * Copyright 2021 Daniel Friesel
 *
 * SPDX-License-Identifier: BSD-2-Clause
 */

#include <stdint.h>

#define DEFLATE_ERR_INPUT_LENGTH (-1)
#define DEFLATE_ERR_METHOD (-2)
#define DEFLATE_ERR_FDICT (-3)
#define DEFLATE_ERR_BLOCK (-4)
#define DEFLATE_ERR_CHECKSUM (-5)
#define DEFLATE_ERR_OUTPUT_LENGTH (-6)
#define DEFLATE_ERR_FCHECK (-7)
#define DEFLATE_ERR_NLEN (-8)
#define DEFLATE_ERR_HUFFMAN (-9)
#define DEFLATE_ERR_OUTPUT_CALLBACK (-10)
#define DEFLATE_ERR_AGAIN (-11)


#define DEFLATE_WITH_LUT

#define DEFLATE_HISTORY_SIZE 32768U

typedef int (*deflate_output_callback_t)(uint8_t byte, void *user_data);
typedef int (*deflate_input_callback_t)(void *user_data);

int32_t inflate(unsigned char *input_buf, uint16_t input_len,
		unsigned char *output_buf, uint16_t output_len);
int32_t inflate_zlib(unsigned char *input_buf, uint16_t input_len,
		     unsigned char *output_buf, uint16_t output_len);
int32_t inflate_zlib_stream_io(deflate_input_callback_t input_callback,
		void *input_user_data, unsigned char *history_buf,
		deflate_output_callback_t output_callback, void *output_user_data);
int32_t inflate_stream_io_continue(void);
