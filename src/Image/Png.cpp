#include <stdlib.h>
#include <string.h>
#include "Png.h"
#include "Image.h"
#include "../Colour.h"
#include "../Memory/Memory.h"
#include "../Memory/MemoryLog.h"
#include "../Platform.h"
#include "../App.h"

#ifdef __DOS__
#include "../DOS/EMS.h"
#include "../DOS/XMS.h"

extern EMSManager ems;
extern XMSManager xms;
#endif

#if defined(MW_DEBUG_MEMORY_LOG) || ENABLE_NETWORK_STATS
#define PNG_LOG_TIMING 1
#include <time.h>
#else
#define PNG_LOG_TIMING 0
#endif

extern "C"
{
	
#include "../../lib/inflate/inflate.h"

}

#define PNG_CONTIGUOUS_INFLATE_LIMIT 8192UL
#define PNG_COOPERATIVE_ROWS_PER_TICK 24U

static uint8_t pngSignature[PNG_SIGNATURE_LENGTH] =
{
	137, 80, 78, 71, 13, 10, 26, 10
};

static uint8_t* pngInflateHistoryBuffer = NULL;

static uint8_t* GetPngInflateHistoryBuffer()
{
	if (!pngInflateHistoryBuffer)
	{
		pngInflateHistoryBuffer = (uint8_t*)malloc(DEFLATE_HISTORY_SIZE);
		MemoryDebugLog("PNG history alloc hist=%p size=%u",
			pngInflateHistoryBuffer,
			(unsigned)DEFLATE_HISTORY_SIZE);
	}

	return pngInflateHistoryBuffer;
}

void PngDecoder::ReleaseSharedBuffers()
{
	if (pngInflateHistoryBuffer)
	{
		MemoryDebugLog("PNG history release hist=%p", pngInflateHistoryBuffer);
		free(pngInflateHistoryBuffer);
		pngInflateHistoryBuffer = NULL;
	}
}

static MemBlockHandle AllocatePngCompressedScratchBlock(uint16_t size)
{
	MemBlockHandle result;

#ifdef __DOS__
	if (ems.IsAvailable())
	{
		result = ems.Allocate(size);
		if (result.IsAllocated())
		{
			return result;
		}
	}

	if (xms.IsAvailable())
	{
		result = xms.Allocate(size);
	}
#endif

	return result;
}

static bool PngOutputUsesOnlyConventionalMemory()
{
#ifdef __DOS__
	if (ems.IsAvailable() || xms.IsAvailable())
	{
		return false;
	}

	return !App::config.useSwap;
#else
	return false;
#endif
}

static bool PngConventionalPageAllocatorHasError()
{
	return PngOutputUsesOnlyConventionalMemory() && MemoryManager::pageAllocator.HasError();
}

#if PNG_LOG_TIMING
static long PngTicksToMs(clock_t ticks)
{
#ifdef _DOS
	return (long)ticks;
#else
	if (CLOCKS_PER_SEC == 1000)
	{
		return (long)ticks;
	}

	return (long)(((long)ticks * 1000L) / CLOCKS_PER_SEC);
#endif
}
#endif

static uint8_t PngPaethPredictor(uint8_t a, uint8_t b, uint8_t c)
{
	int p = (int)a + (int)b - (int)c;
	int pa = p - (int)a;
	int pb = p - (int)b;
	int pc = p - (int)c;

	if (pa < 0)
	{
		pa = -pa;
	}
	if (pb < 0)
	{
		pb = -pb;
	}
	if (pc < 0)
	{
		pc = -pc;
	}

	if (pa <= pb && pa <= pc)
	{
		return a;
	}
	if (pb <= pc)
	{
		return b;
	}
	return c;
}

static size_t PngMinSize(size_t a, size_t b)
{
	return a < b ? a : b;
}

static size_t PngChunkTakeSize(size_t available, uint32_t remaining)
{
	if (remaining < (uint32_t)available)
	{
		return (size_t)remaining;
	}
	return available;
}

PngDecoder::PngDecoder()
	: internalState(ParseSignature)
	, chunkKind(ChunkOther)
	, chunkRemaining(0)
	, chunkPosition(0)
	, crcRemaining(0)
	, headerParsed(false)
	, decoded(false)
	, decodeStarted(false)
	, decodeStreaming(false)
	, cancelRequested(false)
	, seenIDAT(false)
	, hasTransparentColour(false)
	, sourceWidth(0)
	, sourceHeight(0)
	, rowBytes(0)
	, inflatedSize(0)
	, bitDepth(0)
	, colourType(0)
	, channels(0)
	, filterBytesPerPixel(0)
	, paletteEntries(0)
	, alphaEntries(0)
	, transparentGrey(0)
	, transparentRed(0)
	, transparentGreen(0)
	, transparentBlue(0)
	, compressedData(NULL)
	, compressedSize(0)
	, compressedCapacity(0)
	, compressedFirstChunk(NULL)
	, compressedLastChunk(NULL)
	, compressedReadChunk(NULL)
	, compressedReadOffset(0)
	, compressedReadCacheOffset(0)
	, compressedReadCacheSize(0)
	, compressedReadPadding(0)
	, rowBuffer(NULL)
	, prevRowBuffer(NULL)
	, inflateHistory(NULL)
	, streamRowBytesRead(0)
	, streamSourceY(0)
	, streamRowsThisTick(0)
	, streamFilter(0)
	, decodeTicks(0)
{
	memset(palette, 0, sizeof(palette));
	memset(paletteAlpha, 255, sizeof(paletteAlpha));
}

bool PngDecoder::NeedsProcessingTick()
{
	return state == ImageDecoder::Decoding && decodeStarted && !decoded;
}

bool PngDecoder::RequestCancel()
{
	if (!NeedsProcessingTick())
	{
		return false;
	}

	cancelRequested = true;
	return true;
}

PngDecoder::~PngDecoder()
{
	if (compressedData || compressedFirstChunk || rowBuffer || prevRowBuffer || inflateHistory)
	{
		MemoryDebugLog("PNG dtor LEAK? dimsOnly=%d state=%u compressed=%p chunks=%p size=%lu cap=%lu row=%p prev=%p hist=%p",
			(int)onlyDownloadDimensions,
			(unsigned)state,
			compressedData,
			compressedFirstChunk,
			(unsigned long)compressedSize,
			(unsigned long)compressedCapacity,
			rowBuffer,
			prevRowBuffer,
			inflateHistory);
	}

	Cleanup();
}
void PngDecoder::SetError()
{
	MemoryDebugLog("PNG error state=%u chunk=%u chunkRemaining=%lu chunkPosition=%lu crcRemaining=%u header=%d seenIDAT=%d decoded=%d src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u colour=%u depth=%u interlace=%u palette=%u alpha=%u trns=%d",
		(unsigned)internalState,
		(unsigned)chunkKind,
		(unsigned long)chunkRemaining,
		(unsigned long)chunkPosition,
		(unsigned)crcRemaining,
		(int)headerParsed,
		(int)seenIDAT,
		(int)decoded,
		(unsigned)sourceWidth,
		(unsigned)sourceHeight,
		(unsigned)outputImage->width,
		(unsigned)outputImage->height,
		(unsigned long)compressedSize,
		(unsigned long)inflatedSize,
		(unsigned)linesDecoded,
		(unsigned)colourType,
		(unsigned)bitDepth,
		(unsigned)imageHeader.interlaceMode,
		(unsigned)paletteEntries,
		(unsigned)alphaEntries,
		(int)hasTransparentColour);

	if (App::config.networkStats)
	{
		AppNetworkStatsLog("png-decode result=error reason=parse state=%u chunk=%u src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u colour=%u depth=%u interlace=%u header=%d seenIDAT=%d palette=%u alpha=%u trns=%d",
			(unsigned)internalState,
			(unsigned)chunkKind,
			(unsigned)sourceWidth,
			(unsigned)sourceHeight,
			(unsigned)outputImage->width,
			(unsigned)outputImage->height,
			(unsigned long)compressedSize,
			(unsigned long)inflatedSize,
			(unsigned)linesDecoded,
			(unsigned)colourType,
			(unsigned)bitDepth,
			(unsigned)imageHeader.interlaceMode,
			(int)headerParsed,
			(int)seenIDAT,
			(unsigned)paletteEntries,
			(unsigned)alphaEntries,
			(int)hasTransparentColour);
	}

	Cleanup();
	state = ImageDecoder::Error;
}

void PngDecoder::FinishSuccess()
{
	Cleanup();
	state = ImageDecoder::Success;
}

void PngDecoder::Cleanup()
{
	if (compressedData || compressedFirstChunk || rowBuffer || prevRowBuffer || inflateHistory)
	{
		MemoryDebugLog("PNG cleanup compressed=%p chunks=%p size=%lu cap=%lu row=%p prev=%p hist=%p",
			compressedData,
			compressedFirstChunk,
			(unsigned long)compressedSize,
			(unsigned long)compressedCapacity,
			rowBuffer,
			prevRowBuffer,
			inflateHistory);
	}

	if (compressedData)
	{
		free(compressedData);
		compressedData = NULL;
	}

	for (CompressedChunk* chunk = compressedFirstChunk; chunk;)
	{
		CompressedChunk* next = chunk->next;
		if (chunk->data)
		{
			free(chunk->data);
		}
		delete chunk;
		chunk = next;
	}

	compressedSize = 0;
	compressedCapacity = 0;
	compressedFirstChunk = NULL;
	compressedLastChunk = NULL;
	compressedReadChunk = NULL;
	compressedReadOffset = 0;
	compressedReadCacheOffset = 0;
	compressedReadCacheSize = 0;
	compressedReadPadding = 0;

	FreeInflateBuffers();
	decodeStarted = false;
	decodeStreaming = false;
	cancelRequested = false;
	streamRowsThisTick = 0;
	decodeTicks = 0;
}

void PngDecoder::Process(uint8_t* data, size_t dataLength)
{
	if (state != ImageDecoder::Decoding)
	{
		return;
	}

	if (dataLength == 0 && NeedsProcessingTick())
	{
		if (!DecodeImage())
		{
			if (state == ImageDecoder::Decoding)
			{
				SetError();
			}
			return;
		}
		if (decoded)
		{
			FinishSuccess();
		}
		return;
	}

	while (dataLength > 0 && state == ImageDecoder::Decoding)
	{
		switch (internalState)
		{
		case ParseSignature:
			if (FillStruct(&data, dataLength, signature, PNG_SIGNATURE_LENGTH))
			{
				if (memcmp(signature, pngSignature, PNG_SIGNATURE_LENGTH))
				{
					SetError();
					return;
				}
				internalState = ParseChunkHeader;
			}
			break;

		case ParseChunkHeader:
			if (FillStruct(&data, dataLength, &chunkHeader, sizeof(ChunkHeader)))
			{
				chunkRemaining = chunkHeader.length;
				chunkPosition = 0;
				crcRemaining = 4;
				chunkKind = ChunkOther;

				if (!memcmp(chunkHeader.type, "IHDR", 4))
				{
					chunkKind = ChunkIHDR;
				}
				else if (!memcmp(chunkHeader.type, "PLTE", 4))
				{
					chunkKind = ChunkPLTE;
				}
				else if (!memcmp(chunkHeader.type, "tRNS", 4))
				{
					chunkKind = ChunkTRNS;
				}
				else if (!memcmp(chunkHeader.type, "IDAT", 4))
				{
					chunkKind = ChunkIDAT;
				}
				else if (!memcmp(chunkHeader.type, "IEND", 4))
				{
					chunkKind = ChunkIEND;
				}

				if (!headerParsed && chunkKind != ChunkIHDR)
				{
					SetError();
					return;
				}

				if ((chunkKind == ChunkPLTE || chunkKind == ChunkTRNS) && seenIDAT)
				{
					SetError();
					return;
				}

				if (chunkKind == ChunkIEND)
				{
					if (chunkRemaining != 0 || !DecodeImage())
					{
						if (state == ImageDecoder::Decoding)
						{
							SetError();
						}
						return;
					}
					if (decoded)
					{
						FinishSuccess();
					}
					return;
				}

				if (chunkKind == ChunkIHDR)
				{
					if (headerParsed || chunkRemaining != sizeof(ImageHeader))
					{
						SetError();
						return;
					}
					internalState = ParseImageHeader;
				}
				else if (chunkKind == ChunkPLTE)
				{
					if ((chunkRemaining % 3) != 0 || chunkRemaining > sizeof(palette))
					{
						SetError();
						return;
					}
					internalState = chunkRemaining ? ParseChunkData : SkipChunkCRC;
				}
				else if (chunkKind == ChunkTRNS)
				{
					if ((colourType == 0 && chunkRemaining != 2) ||
						(colourType == 2 && chunkRemaining != 6) ||
						(colourType == 3 && chunkRemaining > 256) ||
						(colourType == 4 || colourType == 6))
					{
						SetError();
						return;
					}
					internalState = chunkRemaining ? ParseChunkData : SkipChunkCRC;
				}
				else if (chunkKind == ChunkIDAT)
				{
					seenIDAT = true;
					internalState = chunkRemaining ? ParseChunkData : SkipChunkCRC;
				}
				else
				{
					internalState = chunkRemaining ? SkipChunkData : SkipChunkCRC;
				}
			}
			break;

		case ParseImageHeader:
			if (FillStruct(&data, dataLength, &imageHeader, sizeof(ImageHeader)))
			{
				chunkRemaining = 0;
				if (!BeginImage())
				{
					SetError();
					return;
				}
				if (state != ImageDecoder::Decoding)
				{
					return;
				}
				internalState = SkipChunkCRC;
			}
			break;

		case ParseChunkData:
			if (!ProcessChunkData(&data, dataLength))
			{
				SetError();
				return;
			}
			if (chunkRemaining == 0)
			{
				internalState = SkipChunkCRC;
			}
			break;

		case SkipChunkData:
			{
				size_t bytes = PngChunkTakeSize(dataLength, chunkRemaining);
				data += bytes;
				dataLength -= bytes;
				chunkRemaining -= bytes;
				if (chunkRemaining == 0)
				{
					internalState = SkipChunkCRC;
				}
			}
			break;

		case SkipChunkCRC:
			{
				size_t bytes = PngMinSize(dataLength, crcRemaining);
				data += bytes;
				dataLength -= bytes;
				crcRemaining = (uint8_t)(crcRemaining - bytes);
				if (crcRemaining == 0)
				{
					internalState = ParseChunkHeader;
				}
			}
			break;
		}
	}
}

bool PngDecoder::BeginImage()
{
	uint32_t width = imageHeader.width;
	uint32_t height = imageHeader.height;
	uint32_t bitsPerPixel = 0;
	uint32_t rawRowBytes;
	uint32_t rawSize;

	if (width == 0 || height == 0 || width > 65535UL || height > 65535UL)
	{
		return false;
	}

	if (imageHeader.compressionMethod != 0 || imageHeader.filterMethod != 0)
	{
		return false;
	}

	if (imageHeader.interlaceMode != 0)
	{
		return false;
	}

	bitDepth = imageHeader.bitDepth;
	colourType = imageHeader.colourType;

	switch (colourType)
	{
	case 0:
		if (bitDepth != 1 && bitDepth != 2 && bitDepth != 4 && bitDepth != 8 && bitDepth != 16)
		{
			return false;
		}
		channels = 1;
		bitsPerPixel = bitDepth;
		break;

	case 2:
		if (bitDepth != 8 && bitDepth != 16)
		{
			return false;
		}
		channels = 3;
		bitsPerPixel = (uint32_t)channels * (uint32_t)bitDepth;
		break;

	case 3:
		if (bitDepth != 1 && bitDepth != 2 && bitDepth != 4 && bitDepth != 8)
		{
			return false;
		}
		channels = 1;
		bitsPerPixel = bitDepth;
		break;

	case 4:
		if (bitDepth != 8 && bitDepth != 16)
		{
			return false;
		}
		channels = 2;
		bitsPerPixel = (uint32_t)channels * (uint32_t)bitDepth;
		break;

	case 6:
		if (bitDepth != 8 && bitDepth != 16)
		{
			return false;
		}
		channels = 4;
		bitsPerPixel = (uint32_t)channels * (uint32_t)bitDepth;
		break;

	default:
		return false;
	}

	rawRowBytes = (width * bitsPerPixel + 7) >> 3;

	if (rawRowBytes == 0 || rawRowBytes > 65534UL)
	{
		return false;
	}

	if (height > 0 && rawRowBytes + 1 > 2147483647UL / height)
	{
		return false;
	}

	rawSize = (rawRowBytes + 1) * height;

	if (rawSize == 0)
	{
		return false;
	}

	sourceWidth = (uint16_t)width;
	sourceHeight = (uint16_t)height;
	rowBytes = (uint16_t)rawRowBytes;
	inflatedSize = rawSize;

	filterBytesPerPixel = (uint8_t)((bitsPerPixel + 7) >> 3);
	if (filterBytesPerPixel == 0)
	{
		filterBytesPerPixel = 1;
	}

	CalculateImageDimensions(sourceWidth, sourceHeight);
	headerParsed = true;

	if (onlyDownloadDimensions)
	{
		state = ImageDecoder::Success;
		return true;
	}

	if (inflatedSize > PNG_CONTIGUOUS_INFLATE_LIMIT)
	{
		inflateHistory = GetPngInflateHistoryBuffer();
		if (!inflateHistory)
		{
			return false;
		}
	}

	return true;
}

bool PngDecoder::AllocateOutputImage()
{
	uint32_t linesSize;
	MemBlockHandle* lines;

	if (outputImage->width == 0 || outputImage->height == 0)
	{
		return false;
	}

	outputImage->pitch = outputImage->bpp == 1 ? (outputImage->width + 7) / 8 : outputImage->width;
	linesSize = (uint32_t)sizeof(MemBlockHandle) * (uint32_t)outputImage->height;
	if (linesSize > 65535UL)
	{
		return false;
	}

	if (PngConventionalPageAllocatorHasError())
	{
		MemoryDebugLog("PNG output preflight skip page-oom src=%ux%u out=%ux%u pitch=%u linesSize=%lu pageUsed=%ld/%ld",
			(unsigned)sourceWidth,
			(unsigned)sourceHeight,
			(unsigned)outputImage->width,
			(unsigned)outputImage->height,
			(unsigned)outputImage->pitch,
			(unsigned long)linesSize,
			MemoryManager::pageAllocator.TotalUsed(),
			MemoryManager::pageAllocator.TotalAllocated());
		return false;
	}

	outputImage->lines = MemoryManager::pageBlockAllocator.Allocate((uint16_t)linesSize);
	if (!outputImage->lines.IsAllocated())
	{
		return false;
	}

	lines = outputImage->lines.GetDebug<MemBlockHandle*>(__FILE__, __LINE__);
	for (int y = 0; y < outputImage->height; y++)
	{
		lines[y] = MemoryManager::pageBlockAllocator.Allocate(outputImage->pitch);
		if (!lines[y].IsAllocated())
		{
			outputImage->lines.type = MemBlockHandle::Unallocated;
			return false;
		}
	}

	outputImage->lines.Commit();

	for (int y = 0; y < outputImage->height; y++)
	{
		lines = outputImage->lines.GetDebug<MemBlockHandle*>(__FILE__, __LINE__);
		MemBlockHandle line = lines[y];
		uint8_t* pixels = line.GetDebug<uint8_t*>(__FILE__, __LINE__);
		if (pixels)
		{
			 
			/* Transparent/empty pixel value is 0xff for all indexed output formats. */
			memset(pixels, 0xff, outputImage->pitch);
			line.Commit();
		}
	}

	return true;
}

bool PngDecoder::ProcessChunkData(uint8_t** data, size_t& dataLength)
{
	switch (chunkKind)
	{
	case ChunkPLTE:
		return ProcessPalette(data, dataLength);

	case ChunkTRNS:
		return ProcessTransparency(data, dataLength);

	case ChunkIDAT:
		{
			size_t bytes = PngChunkTakeSize(dataLength, chunkRemaining);
			if (!AppendIDAT(*data, bytes))
			{
				return false;
			}
			*data += bytes;
			dataLength -= bytes;
			chunkRemaining -= bytes;
			chunkPosition += bytes;
		}
		return true;

	default:
		return false;
	}
}

bool PngDecoder::ProcessPalette(uint8_t** data, size_t& dataLength)
{
	while (dataLength > 0 && chunkRemaining > 0)
	{
		uint8_t value = NextByte(data, dataLength);
		uint16_t index = (uint16_t)(chunkPosition / 3);
		uint8_t component = (uint8_t)(chunkPosition % 3);

		if (index >= 256)
		{
			return false;
		}

		palette[index * 3 + component] = value;
		if (component == 2)
		{
			paletteEntries = index + 1;
		}

		chunkPosition++;
		chunkRemaining--;
	}
	return true;
}

bool PngDecoder::ProcessTransparency(uint8_t** data, size_t& dataLength)
{
	while (dataLength > 0 && chunkRemaining > 0)
	{
		uint8_t value = NextByte(data, dataLength);

		if (colourType == 3)
		{
			if (chunkPosition < 256)
			{
				paletteAlpha[chunkPosition] = value;
				alphaEntries = (uint16_t)(chunkPosition + 1);
				if (value != 255)
				{
					outputImage->hasTransparency = true;
				}
			}
		}
		else if (colourType == 0)
		{
			transparentGrey = (uint16_t)((transparentGrey << 8) | value);
			if (chunkPosition == 1)
			{
				hasTransparentColour = true;
				outputImage->hasTransparency = true;
			}
		}
		else if (colourType == 2)
		{
			if (chunkPosition < 2)
			{
				transparentRed = (uint16_t)((transparentRed << 8) | value);
			}
			else if (chunkPosition < 4)
			{
				transparentGreen = (uint16_t)((transparentGreen << 8) | value);
			}
			else
			{
				transparentBlue = (uint16_t)((transparentBlue << 8) | value);
			}

			if (chunkPosition == 5)
			{
				hasTransparentColour = true;
				outputImage->hasTransparency = true;
			}
		}

		chunkPosition++;
		chunkRemaining--;
	}
	return true;
}

bool PngDecoder::AppendIDAT(uint8_t* data, size_t length)
{
	size_t written;

	if (length == 0)
	{
		return true;
	}

	if (PngConventionalPageAllocatorHasError())
	{
		MemoryDebugLog("PNG idat skip page-oom src=%ux%u bytes=%lu append=%lu pageUsed=%ld/%ld",
			(unsigned)sourceWidth,
			(unsigned)sourceHeight,
			(unsigned long)compressedSize,
			(unsigned long)length,
			MemoryManager::pageAllocator.TotalUsed(),
			MemoryManager::pageAllocator.TotalAllocated());
		return false;
	}

	if ((uint32_t)length > PNG_MAX_COMPRESSED_SIZE ||
		compressedSize > PNG_MAX_COMPRESSED_SIZE - (uint32_t)length)
	{
		return false;
	}

	while (length > 0)
	{
		written = PNG_IDAT_CHUNK_SIZE;
		if (written > length)
		{
			written = length;
		}

		if (!AppendIDATChunk(data, written))
		{
			return false;
		}

		data += written;
		length -= written;
	}

	return true;
}

bool PngDecoder::AppendIDATChunk(uint8_t* data, size_t length)
{
	size_t freeBytes;
	size_t bytesToCopy;

	while (length > 0)
	{
		if (!compressedLastChunk || compressedLastChunk->size >= PNG_IDAT_CHUNK_SIZE)
		{
			CompressedChunk* chunk = new CompressedChunk;
			if (!chunk)
			{
				return false;
			}

			chunk->next = NULL;
			chunk->size = 0;
			chunk->data = NULL;
			chunk->dataBlock = AllocatePngCompressedScratchBlock(PNG_IDAT_CHUNK_SIZE);

			if (!chunk->dataBlock.IsAllocated())
			{
				chunk->data = (uint8_t*)malloc(PNG_IDAT_CHUNK_SIZE);
				if (!chunk->data)
				{
					delete chunk;
					return false;
				}
			}

			if (compressedLastChunk)
			{
				compressedLastChunk->next = chunk;
			}
			else
			{
				compressedFirstChunk = chunk;
			}

			compressedLastChunk = chunk;
			if (compressedCapacity <= PNG_MAX_COMPRESSED_SIZE - PNG_IDAT_CHUNK_SIZE)
			{
				compressedCapacity += PNG_IDAT_CHUNK_SIZE;
			}
			else
			{
				compressedCapacity = PNG_MAX_COMPRESSED_SIZE;
			}
		}

		freeBytes = PNG_IDAT_CHUNK_SIZE - compressedLastChunk->size;
		bytesToCopy = length < freeBytes ? length : freeBytes;

		uint8_t* chunkData = GetCompressedChunkData(compressedLastChunk);
		if (!chunkData)
		{
			return false;
		}

		memcpy(chunkData + compressedLastChunk->size, data, bytesToCopy);
		compressedLastChunk->size = (uint16_t)(compressedLastChunk->size + bytesToCopy);
		if (compressedLastChunk->dataBlock.IsAllocated())
		{
			compressedLastChunk->dataBlock.Commit();
		}
		compressedSize += (uint32_t)bytesToCopy;

		data += bytesToCopy;
		length -= bytesToCopy;
	}

	return true;
}

uint8_t* PngDecoder::GetCompressedChunkData(CompressedChunk* chunk)
{
	if (!chunk)
	{
		return NULL;
	}

	if (chunk->dataBlock.IsAllocated())
	{
		return chunk->dataBlock.GetDebug<uint8_t*>(__FILE__, __LINE__);
	}

	return chunk->data;
}

bool PngDecoder::BuildCompressedDataBuffer()
{
	uint8_t* ptr;

	if (compressedData)
	{
		return true;
	}

	if (compressedSize > 65535UL - PNG_COMPRESSED_PADDING)
	{
		return false;
	}

	compressedData = (uint8_t*)malloc((size_t)compressedSize + PNG_COMPRESSED_PADDING);
	if (!compressedData)
	{
		return false;
	}

	ptr = compressedData;
	for (CompressedChunk* chunk = compressedFirstChunk; chunk; chunk = chunk->next)
	{
		uint8_t* chunkData = GetCompressedChunkData(chunk);
		if (!chunkData)
		{
			free(compressedData);
			compressedData = NULL;
			return false;
		}

		memcpy(ptr, chunkData, chunk->size);
		ptr += chunk->size;
	}

	memset(compressedData + (size_t)compressedSize, 0, PNG_COMPRESSED_PADDING);
	return true;
}

bool PngDecoder::IsStreamingDecode() const
{
	return inflatedSize > PNG_CONTIGUOUS_INFLATE_LIMIT ||
		compressedSize > PNG_CONTIGUOUS_INFLATE_LIMIT;
}

void PngDecoder::FinishDecodeSuccess()
{
	decoded = true;
	linesDecoded = outputImage->height;
}

bool PngDecoder::DecodeImage()
{
	int32_t inflateResult;
	bool result;
#if PNG_LOG_TIMING
	clock_t startTime;
	clock_t totalTime;
#endif

	if (decoded)
	{
		return true;
	}

#if PNG_LOG_TIMING
	startTime = clock();
#endif

	if (!seenIDAT || compressedSize < 4 || (colourType == 3 && paletteEntries == 0))
	{
#if PNG_LOG_TIMING
		totalTime = clock() - startTime;
#endif

		MemoryDebugLog("PNG decode error reason=bad-data src=%ux%u out=%ux%u bytes=%lu lines=%u totalMs=%ld seenIDAT=%d colour=%u depth=%u interlace=%u palette=%u",
			(unsigned)sourceWidth,
			(unsigned)sourceHeight,
			(unsigned)outputImage->width,
			(unsigned)outputImage->height,
			(unsigned long)compressedSize,
			(unsigned)linesDecoded,
			PngTicksToMs(totalTime),
			(int)seenIDAT,
			(unsigned)colourType,
			(unsigned)bitDepth,
			(unsigned)imageHeader.interlaceMode,
			(unsigned)paletteEntries);

		if (App::config.networkStats)
		{
			AppNetworkStatsLog("png-decode result=error reason=bad-data src=%ux%u out=%ux%u bytes=%lu lines=%u totalMs=%ld seenIDAT=%d colour=%u depth=%u interlace=%u palette=%u",
				(unsigned)sourceWidth,
				(unsigned)sourceHeight,
				(unsigned)outputImage->width,
				(unsigned)outputImage->height,
				(unsigned long)compressedSize,
				(unsigned)linesDecoded,
				PngTicksToMs(totalTime),
				(int)seenIDAT,
				(unsigned)colourType,
				(unsigned)bitDepth,
				(unsigned)imageHeader.interlaceMode,
				(unsigned)paletteEntries);
		}

		return false;
	}

	if (!IsStreamingDecode() &&
		BuildCompressedDataBuffer())
	{
		uint8_t* inflatedData = (uint8_t*)malloc((size_t)inflatedSize);
		if (!inflatedData)
		{
#if PNG_LOG_TIMING
			totalTime = clock() - startTime;
#endif

			MemoryDebugLog("PNG decode error reason=malloc src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u totalMs=%ld colour=%u depth=%u interlace=%u",
				(unsigned)sourceWidth,
				(unsigned)sourceHeight,
				(unsigned)outputImage->width,
				(unsigned)outputImage->height,
				(unsigned long)compressedSize,
				(unsigned long)inflatedSize,
				(unsigned)linesDecoded,
				PngTicksToMs(totalTime),
				(unsigned)colourType,
				(unsigned)bitDepth,
				(unsigned)imageHeader.interlaceMode);

			if (App::config.networkStats)
			{
				AppNetworkStatsLog("png-decode result=error reason=malloc src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u totalMs=%ld colour=%u depth=%u interlace=%u",
					(unsigned)sourceWidth,
					(unsigned)sourceHeight,
					(unsigned)outputImage->width,
					(unsigned)outputImage->height,
					(unsigned long)compressedSize,
					(unsigned long)inflatedSize,
					(unsigned)linesDecoded,
					PngTicksToMs(totalTime),
					(unsigned)colourType,
					(unsigned)bitDepth,
					(unsigned)imageHeader.interlaceMode);
			}

			return false;
		}

		inflateResult = inflate_zlib(compressedData, (uint16_t)compressedSize, inflatedData, (uint16_t)inflatedSize);
		if (inflateResult < 0 || (uint32_t)inflateResult != inflatedSize)
		{
#if PNG_LOG_TIMING
			totalTime = clock() - startTime;
#endif

			MemoryDebugLog("PNG decode error reason=inflate code=%ld src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u totalMs=%ld colour=%u depth=%u interlace=%u",
				(long)inflateResult,
				(unsigned)sourceWidth,
				(unsigned)sourceHeight,
				(unsigned)outputImage->width,
				(unsigned)outputImage->height,
				(unsigned long)compressedSize,
				(unsigned long)inflatedSize,
				(unsigned)linesDecoded,
				PngTicksToMs(totalTime),
				(unsigned)colourType,
				(unsigned)bitDepth,
				(unsigned)imageHeader.interlaceMode);

			if (App::config.networkStats)
			{
				AppNetworkStatsLog("png-decode result=error reason=inflate code=%ld src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u totalMs=%ld colour=%u depth=%u interlace=%u",
					(long)inflateResult,
					(unsigned)sourceWidth,
					(unsigned)sourceHeight,
					(unsigned)outputImage->width,
					(unsigned)outputImage->height,
					(unsigned long)compressedSize,
					(unsigned long)inflatedSize,
					(unsigned)linesDecoded,
					PngTicksToMs(totalTime),
					(unsigned)colourType,
					(unsigned)bitDepth,
					(unsigned)imageHeader.interlaceMode);
			}

			free(inflatedData);
			return false;
		}

		if (!AllocateOutputImage())
		{
			free(inflatedData);
			return false;
		}

		result = UnfilterScanlines(inflatedData);
		free(inflatedData);
	}
	else
	{
		bool firstDecodeTick = !decodeStarted;

		if (firstDecodeTick)
		{
			if (!AllocateInflateBuffers())
			{
#if PNG_LOG_TIMING
				totalTime = clock() - startTime;
#endif

				MemoryDebugLog("PNG decode error reason=malloc src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u totalMs=%ld colour=%u depth=%u interlace=%u",
					(unsigned)sourceWidth,
					(unsigned)sourceHeight,
					(unsigned)outputImage->width,
					(unsigned)outputImage->height,
					(unsigned long)compressedSize,
					(unsigned long)inflatedSize,
					(unsigned)linesDecoded,
					PngTicksToMs(totalTime),
					(unsigned)colourType,
					(unsigned)bitDepth,
					(unsigned)imageHeader.interlaceMode);

				if (App::config.networkStats)
				{
					AppNetworkStatsLog("png-decode result=error reason=malloc src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u totalMs=%ld colour=%u depth=%u interlace=%u",
						(unsigned)sourceWidth,
						(unsigned)sourceHeight,
						(unsigned)outputImage->width,
						(unsigned)outputImage->height,
						(unsigned long)compressedSize,
						(unsigned long)inflatedSize,
						(unsigned)linesDecoded,
						PngTicksToMs(totalTime),
						(unsigned)colourType,
						(unsigned)bitDepth,
						(unsigned)imageHeader.interlaceMode);
				}

				return false;
			}

			if (!AllocateOutputImage())
			{
				return false;
			}

			ResetCompressedInput();
			decodeStarted = true;
			decodeStreaming = true;
			MemoryDebugLog("PNG decode begin cooperative src=%ux%u out=%ux%u bytes=%lu inflated=%lu rowsPerTick=%u",
				(unsigned)sourceWidth,
				(unsigned)sourceHeight,
				(unsigned)outputImage->width,
				(unsigned)outputImage->height,
				(unsigned long)compressedSize,
				(unsigned long)inflatedSize,
				(unsigned)PNG_COOPERATIVE_ROWS_PER_TICK);
		}

		streamRowsThisTick = 0;
		inflateResult = firstDecodeTick
			? inflate_zlib_stream_io(InflateInputByte, this, inflateHistory, InflateOutputByte, this)
			: inflate_stream_io_continue();
#if PNG_LOG_TIMING
		decodeTicks += (long)(clock() - startTime);
#endif

		if (inflateResult == DEFLATE_ERR_AGAIN)
		{
			return true;
		}

		if (inflateResult == DEFLATE_ERR_OUTPUT_CALLBACK && cancelRequested)
		{
			state = ImageDecoder::Cancelled;
			MemoryDebugLog("PNG decode cancelled src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u totalMs=%ld",
				(unsigned)sourceWidth,
				(unsigned)sourceHeight,
				(unsigned)outputImage->width,
				(unsigned)outputImage->height,
				(unsigned long)compressedSize,
				(unsigned long)inflatedSize,
				(unsigned)linesDecoded,
				PngTicksToMs(decodeTicks));
			if (App::config.networkStats)
			{
				AppNetworkStatsLog("png-decode result=cancel src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u totalMs=%ld",
					(unsigned)sourceWidth,
					(unsigned)sourceHeight,
					(unsigned)outputImage->width,
					(unsigned)outputImage->height,
					(unsigned long)compressedSize,
					(unsigned long)inflatedSize,
					(unsigned)linesDecoded,
					PngTicksToMs(decodeTicks));
			}
			return false;
		}

		result = inflateResult >= 0
			&& (uint32_t)inflateResult == inflatedSize
			&& streamSourceY == sourceHeight
			&& streamRowBytesRead == 0;

		if (!result)
		{
#if PNG_LOG_TIMING
			totalTime = clock() - startTime;
#endif

			MemoryDebugLog("PNG decode error reason=inflate code=%ld src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u totalMs=%ld colour=%u depth=%u interlace=%u",
				(long)inflateResult,
				(unsigned)sourceWidth,
				(unsigned)sourceHeight,
				(unsigned)outputImage->width,
				(unsigned)outputImage->height,
				(unsigned long)compressedSize,
				(unsigned long)inflatedSize,
				(unsigned)linesDecoded,
				PngTicksToMs(totalTime),
				(unsigned)colourType,
				(unsigned)bitDepth,
				(unsigned)imageHeader.interlaceMode);

			if (App::config.networkStats)
			{
				AppNetworkStatsLog("png-decode result=error reason=inflate code=%ld src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u totalMs=%ld colour=%u depth=%u interlace=%u",
					(long)inflateResult,
					(unsigned)sourceWidth,
					(unsigned)sourceHeight,
					(unsigned)outputImage->width,
					(unsigned)outputImage->height,
					(unsigned long)compressedSize,
					(unsigned long)inflatedSize,
					(unsigned)linesDecoded,
					PngTicksToMs(totalTime),
					(unsigned)colourType,
					(unsigned)bitDepth,
					(unsigned)imageHeader.interlaceMode);
			}

			return false;
		}
	}

#if PNG_LOG_TIMING
	totalTime = decodeStarted ? decodeTicks : (clock() - startTime);
#endif

	if (result)
	{
		FinishDecodeSuccess();
		MemoryDebugLog("PNG decode ok src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u totalMs=%ld bpp=%u colour=%u depth=%u interlace=%u alpha=%d trns=%d",
			(unsigned)sourceWidth,
			(unsigned)sourceHeight,
			(unsigned)outputImage->width,
			(unsigned)outputImage->height,
			(unsigned long)compressedSize,
			(unsigned long)inflatedSize,
			(unsigned)linesDecoded,
			PngTicksToMs(totalTime),
			(unsigned)outputImage->bpp,
			(unsigned)colourType,
			(unsigned)bitDepth,
			(unsigned)imageHeader.interlaceMode,
			(int)outputImage->hasTransparency,
			(int)hasTransparentColour);

		if (App::config.networkStats)
		{
			AppNetworkStatsLog("png-decode result=ok src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u totalMs=%ld bpp=%u colour=%u depth=%u interlace=%u alpha=%d trns=%d",
				(unsigned)sourceWidth,
				(unsigned)sourceHeight,
				(unsigned)outputImage->width,
				(unsigned)outputImage->height,
				(unsigned long)compressedSize,
				(unsigned long)inflatedSize,
				(unsigned)linesDecoded,
				PngTicksToMs(totalTime),
				(unsigned)outputImage->bpp,
				(unsigned)colourType,
				(unsigned)bitDepth,
				(unsigned)imageHeader.interlaceMode,
				(int)outputImage->hasTransparency,
				(int)hasTransparentColour);
		}
	}
	else
	{
		MemoryDebugLog("PNG decode error reason=render src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u totalMs=%ld colour=%u depth=%u interlace=%u",
			(unsigned)sourceWidth,
			(unsigned)sourceHeight,
			(unsigned)outputImage->width,
			(unsigned)outputImage->height,
			(unsigned long)compressedSize,
			(unsigned long)inflatedSize,
			(unsigned)linesDecoded,
			PngTicksToMs(totalTime),
			(unsigned)colourType,
			(unsigned)bitDepth,
			(unsigned)imageHeader.interlaceMode);

		if (App::config.networkStats)
		{
			AppNetworkStatsLog("png-decode result=error reason=render src=%ux%u out=%ux%u bytes=%lu inflated=%lu lines=%u totalMs=%ld colour=%u depth=%u interlace=%u",
				(unsigned)sourceWidth,
				(unsigned)sourceHeight,
				(unsigned)outputImage->width,
				(unsigned)outputImage->height,
				(unsigned long)compressedSize,
				(unsigned long)inflatedSize,
				(unsigned)linesDecoded,
				PngTicksToMs(totalTime),
				(unsigned)colourType,
				(unsigned)bitDepth,
				(unsigned)imageHeader.interlaceMode);
		}
	}

	return result;
}

bool PngDecoder::UnfilterScanlines(uint8_t* inflatedData)
{
	uint8_t* source = inflatedData;

	rowBuffer = (uint8_t*)malloc(rowBytes);
	prevRowBuffer = (uint8_t*)malloc(rowBytes);
	if (!rowBuffer || !prevRowBuffer)
	{
		FreeInflateBuffers();
		return false;
	}

	memset(prevRowBuffer, 0, rowBytes);

	for (uint16_t y = 0; y < sourceHeight; y++)
	{
		uint8_t filter = *source++;
		memcpy(rowBuffer, source, rowBytes);
		source += rowBytes;

		if (!UnfilterCurrentRow(filter))
		{
			return false;
		}

		EmitSourceRow(rowBuffer, y);

		uint8_t* temp = prevRowBuffer;
		prevRowBuffer = rowBuffer;
		rowBuffer = temp;
	}

	return true;
}

bool PngDecoder::AllocateInflateBuffers()
{
	rowBuffer = (uint8_t*)malloc(rowBytes);
	prevRowBuffer = (uint8_t*)malloc(rowBytes);
	if (!inflateHistory)
	{
		inflateHistory = GetPngInflateHistoryBuffer();
	}

	if (!rowBuffer || !prevRowBuffer || !inflateHistory)
	{
		FreeInflateBuffers();
		return false;
	}

	memset(prevRowBuffer, 0, rowBytes);
	streamRowBytesRead = 0;
	streamSourceY = 0;
	streamRowsThisTick = 0;
	streamFilter = 0;
	return true;
}

void PngDecoder::FreeInflateBuffers()
{
	if (rowBuffer)
	{
		free(rowBuffer);
		rowBuffer = NULL;
	}

	if (prevRowBuffer)
	{
		free(prevRowBuffer);
		prevRowBuffer = NULL;
	}

	inflateHistory = NULL;
	streamRowBytesRead = 0;
	streamSourceY = 0;
	streamRowsThisTick = 0;
	streamFilter = 0;
}

void PngDecoder::ResetCompressedInput()
{
	compressedReadChunk = compressedFirstChunk;
	compressedReadOffset = 0;
	compressedReadCacheOffset = 0;
	compressedReadCacheSize = 0;
	compressedReadPadding = 0;
}

bool PngDecoder::FillCompressedReadCache()
{
	uint8_t* chunkData;
	uint16_t bytesAvailable;
	uint16_t bytesToCopy;

	compressedReadCacheOffset = 0;
	compressedReadCacheSize = 0;

	while (compressedReadChunk && compressedReadOffset >= compressedReadChunk->size)
	{
		compressedReadChunk = compressedReadChunk->next;
		compressedReadOffset = 0;
	}

	if (!compressedReadChunk)
	{
		return false;
	}

	chunkData = GetCompressedChunkData(compressedReadChunk);
	if (!chunkData)
	{
		return false;
	}

	bytesAvailable = compressedReadChunk->size - compressedReadOffset;
	bytesToCopy = bytesAvailable;
	if (bytesToCopy > PNG_COMPRESSED_READ_CACHE_SIZE)
	{
		bytesToCopy = PNG_COMPRESSED_READ_CACHE_SIZE;
	}

	memcpy(compressedReadCache, chunkData + compressedReadOffset, bytesToCopy);
	compressedReadOffset = (uint16_t)(compressedReadOffset + bytesToCopy);
	compressedReadCacheSize = bytesToCopy;
	return bytesToCopy > 0;
}

int PngDecoder::ReadCompressedByte()
{
	if (compressedReadCacheOffset >= compressedReadCacheSize && !FillCompressedReadCache())
	{
		if (compressedReadPadding < PNG_COMPRESSED_PADDING)
		{
			compressedReadPadding++;
			return 0;
		}

		return -1;
	}

	return compressedReadCache[compressedReadCacheOffset++];
}

int PngDecoder::InflateInputByte(void* userData)
{
	PngDecoder* decoder = (PngDecoder*)userData;
	return decoder->ReadCompressedByte();
}

int PngDecoder::InflateOutputByte(uint8_t byte, void* userData)
{
	PngDecoder* decoder = (PngDecoder*)userData;
	if (decoder->cancelRequested)
	{
		return 1;
	}

	if (!decoder->ConsumeInflatedByte(byte))
	{
		return 1;
	}

	if (decoder->decodeStreaming &&
		decoder->streamRowsThisTick >= PNG_COOPERATIVE_ROWS_PER_TICK &&
		decoder->streamSourceY < decoder->sourceHeight)
	{
		return DEFLATE_ERR_AGAIN;
	}

	return 0;
}

bool PngDecoder::ConsumeInflatedByte(uint8_t byte)
{
	if (streamSourceY >= sourceHeight)
	{
		return false;
	}

	if (streamRowBytesRead == 0)
	{
		streamFilter = byte;
		streamRowBytesRead = 1;
		return true;
	}

	rowBuffer[streamRowBytesRead - 1] = byte;
	streamRowBytesRead++;

	if (streamRowBytesRead > rowBytes)
	{
		if (!UnfilterCurrentRow(streamFilter))
		{
			return false;
		}

		EmitSourceRow(rowBuffer, streamSourceY);

		uint8_t* temp = prevRowBuffer;
		prevRowBuffer = rowBuffer;
		rowBuffer = temp;

		streamSourceY++;
		streamRowsThisTick++;
		streamRowBytesRead = 0;
	}

	return true;
}

bool PngDecoder::UnfilterCurrentRow(uint8_t filter)
{
	switch (filter)
	{
	case 0:
		break;

	case 1:
		{
			uint16_t bpp = filterBytesPerPixel;
			uint16_t i;

			if (bpp > rowBytes)
			{
				bpp = rowBytes;
			}

			for (i = bpp; i < rowBytes; i++)
			{
				rowBuffer[i] = (uint8_t)(rowBuffer[i] + rowBuffer[i - bpp]);
			}
		}
		break;

	case 2:
		for (uint16_t i = 0; i < rowBytes; i++)
		{
			rowBuffer[i] = (uint8_t)(rowBuffer[i] + prevRowBuffer[i]);
		}
		break;

	case 3:
		{
			uint16_t bpp = filterBytesPerPixel;
			uint16_t i;

			if (bpp > rowBytes)
			{
				bpp = rowBytes;
			}

			for (i = 0; i < bpp; i++)
			{
				rowBuffer[i] = (uint8_t)(rowBuffer[i] + (prevRowBuffer[i] >> 1));
			}

			for (i = bpp; i < rowBytes; i++)
			{
				uint8_t left = rowBuffer[i - bpp];
				uint8_t up = prevRowBuffer[i];
				rowBuffer[i] = (uint8_t)(rowBuffer[i] + ((left + up) >> 1));
			}
		}
		break;

	case 4:
		{
			uint16_t bpp = filterBytesPerPixel;
			uint16_t i;

			if (bpp > rowBytes)
			{
				bpp = rowBytes;
			}

			for (i = 0; i < bpp; i++)
			{
				rowBuffer[i] = (uint8_t)(rowBuffer[i] + prevRowBuffer[i]);
			}

			for (i = bpp; i < rowBytes; i++)
			{
				uint8_t left = rowBuffer[i - bpp];
				uint8_t up = prevRowBuffer[i];
				uint8_t upLeft = prevRowBuffer[i - bpp];
				rowBuffer[i] = (uint8_t)(rowBuffer[i] + PngPaethPredictor(left, up, upLeft));
			}
		}
		break;

	default:
		return false;
	}

	return true;
}

void PngDecoder::EmitSourceRow(uint8_t* sourceRow, uint16_t sourceY)
{
	if (outputImage->height == sourceHeight)
	{
		if (sourceY < (uint16_t)outputImage->height)
		{
			EmitRow(sourceRow, sourceY);
			linesDecoded = sourceY + 1;
		}
		return;
	}

	int firstOutputY = (int)(((uint32_t)sourceY * (uint32_t)outputImage->height) / sourceHeight);
	int lastOutputY = (int)((((uint32_t)sourceY + 1) * (uint32_t)outputImage->height) / sourceHeight);

	for (int y = firstOutputY; y < lastOutputY && y < outputImage->height; y++)
	{
		EmitRow(sourceRow, y);
		linesDecoded = y + 1;
	}
}

void PngDecoder::EmitRow(uint8_t* sourceRow, int outputY)
{
	MemBlockHandle* lines = outputImage->lines.GetDebug<MemBlockHandle*>(__FILE__, __LINE__);
	MemBlockHandle lineOutput = lines[outputY];
	uint8_t* output = lineOutput.GetDebug<uint8_t*>(__FILE__, __LINE__);
	bool noScaleX = outputImage->width == sourceWidth;

	if (outputImage->bpp == 8)
	{
		if (noScaleX && colourType == 0 && bitDepth == 8 && !hasTransparentColour)
		{
			for (int x = 0; x < outputImage->width; x++)
			{
				uint8_t grey = sourceRow[x];
				int dither = colourDitherMatrix[((outputY & 3) << 2) + (x & 3)];
				output[x] = MapColour(grey, grey, grey, dither);
			}

			lineOutput.Commit();
			return;
		}

		if (noScaleX && colourType == 2 && bitDepth == 8 && !hasTransparentColour)
		{
			uint8_t* src = sourceRow;

			for (int x = 0; x < outputImage->width; x++)
			{
				uint8_t red = *src++;
				uint8_t green = *src++;
				uint8_t blue = *src++;
				int dither = colourDitherMatrix[((outputY & 3) << 2) + (x & 3)];
				output[x] = MapColour(red, green, blue, dither);
			}

			lineOutput.Commit();
			return;
		}

		if (noScaleX && colourType == 6 && bitDepth == 8)
		{
			uint8_t* src = sourceRow;

			for (int x = 0; x < outputImage->width; x++)
			{
				uint8_t red = *src++;
				uint8_t green = *src++;
				uint8_t blue = *src++;
				uint8_t alpha = *src++;

				if (alpha < 128)
				{
					output[x] = TRANSPARENT_COLOUR_VALUE;
					outputImage->hasTransparency = true;
				}
				else
				{
					int dither = colourDitherMatrix[((outputY & 3) << 2) + (x & 3)];
					output[x] = MapColour(red, green, blue, dither);
				}
			}

			lineOutput.Commit();
			return;
		}

		if (noScaleX && colourType == 4 && bitDepth == 8)
		{
			uint8_t* src = sourceRow;

			for (int x = 0; x < outputImage->width; x++)
			{
				uint8_t grey = *src++;
				uint8_t alpha = *src++;

				if (alpha < 128)
				{
					output[x] = TRANSPARENT_COLOUR_VALUE;
					outputImage->hasTransparency = true;
				}
				else
				{
					int dither = colourDitherMatrix[((outputY & 3) << 2) + (x & 3)];
					output[x] = MapColour(grey, grey, grey, dither);
				}
			}

			lineOutput.Commit();
			return;
		}

		if (noScaleX && colourType == 3 && bitDepth == 8)
		{
			if (!outputImage->hasTransparency)
			{
				for (int x = 0; x < outputImage->width; x++)
				{
					uint8_t index = sourceRow[x];

					if (index < paletteEntries)
					{
						uint8_t red = palette[index * 3];
						uint8_t green = palette[index * 3 + 1];
						uint8_t blue = palette[index * 3 + 2];
						int dither = colourDitherMatrix[((outputY & 3) << 2) + (x & 3)];
						output[x] = MapColour(red, green, blue, dither);
					}
					else
					{
						output[x] = Platform::video->paletteLUT[RGB332(0, 0, 0)];
					}
				}
			}
			else
			{
				for (int x = 0; x < outputImage->width; x++)
				{
					uint8_t index = sourceRow[x];

					if (index < paletteEntries)
					{
						uint8_t alpha = paletteAlpha[index];

						if (alpha < 128)
						{
							output[x] = TRANSPARENT_COLOUR_VALUE;
						}
						else
						{
							uint8_t red = palette[index * 3];
							uint8_t green = palette[index * 3 + 1];
							uint8_t blue = palette[index * 3 + 2];
							int dither = colourDitherMatrix[((outputY & 3) << 2) + (x & 3)];
							output[x] = MapColour(red, green, blue, dither);
						}
					}
					else
					{
						output[x] = Platform::video->paletteLUT[RGB332(0, 0, 0)];
					}
				}
			}

			lineOutput.Commit();
			return;
		}

		{
			uint32_t sourceXfp = 0;
			uint32_t sourceXstep = ((uint32_t)sourceWidth << 16) / (uint32_t)outputImage->width;

			for (int x = 0; x < outputImage->width; x++)
			{
				uint16_t sourceX = (uint16_t)(sourceXfp >> 16);
				uint8_t red, green, blue, alpha;

				if (sourceX >= sourceWidth)
				{
					sourceX = sourceWidth - 1;
				}

				GetSourcePixel(sourceRow, sourceX, red, green, blue, alpha);

				if (alpha < 128)
				{
					output[x] = TRANSPARENT_COLOUR_VALUE;
					outputImage->hasTransparency = true;
				}
				else
				{
					int dither = colourDitherMatrix[((outputY & 3) << 2) + (x & 3)];
					output[x] = MapColour(red, green, blue, dither);
				}

				sourceXfp += sourceXstep;
			}
		}
	}
	else
	{
		uint8_t* out = output;
		uint8_t buffer = 0;
		uint8_t mask = 0x80;
		const uint8_t* ditherPattern = greyDitherMatrix + 16 * (outputY & 15);

		if (noScaleX && colourType == 0 && bitDepth == 8 && !hasTransparentColour)
		{
			for (int x = 0; x < outputImage->width; x++)
			{
				uint8_t grey = sourceRow[x];

				if (grey > ditherPattern[x & 15])
				{
					buffer |= mask;
				}

				mask >>= 1;
				if (!mask)
				{
					*out++ = buffer;
					buffer = 0;
					mask = 0x80;
				}
			}

			if (mask != 0x80)
			{
				*out = buffer;
			}

			lineOutput.Commit();
			return;
		}

		if (noScaleX && colourType == 2 && bitDepth == 8 && !hasTransparentColour)
		{
			uint8_t* src = sourceRow;

			for (int x = 0; x < outputImage->width; x++)
			{
				uint8_t red = *src++;
				uint8_t green = *src++;
				uint8_t blue = *src++;
				uint8_t grey = RGB_TO_GREY(red, green, blue);

				if (grey > ditherPattern[x & 15])
				{
					buffer |= mask;
				}

				mask >>= 1;
				if (!mask)
				{
					*out++ = buffer;
					buffer = 0;
					mask = 0x80;
				}
			}

			if (mask != 0x80)
			{
				*out = buffer;
			}

			lineOutput.Commit();
			return;
		}

		if (noScaleX && colourType == 6 && bitDepth == 8)
		{
			uint8_t* src = sourceRow;

			for (int x = 0; x < outputImage->width; x++)
			{
				uint8_t red = *src++;
				uint8_t green = *src++;
				uint8_t blue = *src++;
				uint8_t alpha = *src++;
				uint8_t grey = RGB_TO_GREY(red, green, blue);

				if (alpha < 128 || grey > ditherPattern[x & 15])
				{
					buffer |= mask;
				}

				mask >>= 1;
				if (!mask)
				{
					*out++ = buffer;
					buffer = 0;
					mask = 0x80;
				}
			}

			if (mask != 0x80)
			{
				*out = buffer;
			}

			lineOutput.Commit();
			return;
		}

		if (noScaleX && colourType == 4 && bitDepth == 8)
		{
			uint8_t* src = sourceRow;

			for (int x = 0; x < outputImage->width; x++)
			{
				uint8_t grey = *src++;
				uint8_t alpha = *src++;

				if (alpha < 128 || grey > ditherPattern[x & 15])
				{
					buffer |= mask;
				}

				mask >>= 1;
				if (!mask)
				{
					*out++ = buffer;
					buffer = 0;
					mask = 0x80;
				}
			}

			if (mask != 0x80)
			{
				*out = buffer;
			}

			lineOutput.Commit();
			return;
		}

		if (noScaleX && colourType == 3 && bitDepth == 8)
		{
			if (!outputImage->hasTransparency)
			{
				for (int x = 0; x < outputImage->width; x++)
				{
					uint8_t index = sourceRow[x];
					uint8_t grey = 0;

					if (index < paletteEntries)
					{
						uint8_t red = palette[index * 3];
						uint8_t green = palette[index * 3 + 1];
						uint8_t blue = palette[index * 3 + 2];
						grey = RGB_TO_GREY(red, green, blue);
					}

					if (grey > ditherPattern[x & 15])
					{
						buffer |= mask;
					}

					mask >>= 1;
					if (!mask)
					{
						*out++ = buffer;
						buffer = 0;
						mask = 0x80;
					}
				}
			}
			else
			{
				for (int x = 0; x < outputImage->width; x++)
				{
					uint8_t index = sourceRow[x];
					uint8_t grey = 0;
					uint8_t alpha = 255;

					if (index < paletteEntries)
					{
						uint8_t red = palette[index * 3];
						uint8_t green = palette[index * 3 + 1];
						uint8_t blue = palette[index * 3 + 2];

						grey = RGB_TO_GREY(red, green, blue);
						alpha = paletteAlpha[index];
					}

					if (alpha < 128 || grey > ditherPattern[x & 15])
					{
						buffer |= mask;
					}

					mask >>= 1;
					if (!mask)
					{
						*out++ = buffer;
						buffer = 0;
						mask = 0x80;
					}
				}
			}

			if (mask != 0x80)
			{
				*out = buffer;
			}

			lineOutput.Commit();
			return;
		}

		{
			uint32_t sourceXfp = 0;
			uint32_t sourceXstep = ((uint32_t)sourceWidth << 16) / (uint32_t)outputImage->width;

			for (int x = 0; x < outputImage->width; x++)
			{
				uint16_t sourceX = (uint16_t)(sourceXfp >> 16);
				uint8_t red, green, blue, alpha;
				uint8_t grey;

				if (sourceX >= sourceWidth)
				{
					sourceX = sourceWidth - 1;
				}

				GetSourcePixel(sourceRow, sourceX, red, green, blue, alpha);
				grey = RGB_TO_GREY(red, green, blue);

				if (alpha < 128 || grey > ditherPattern[x & 15])
				{
					buffer |= mask;
				}

				mask >>= 1;
				if (!mask)
				{
					*out++ = buffer;
					buffer = 0;
					mask = 0x80;
				}

				sourceXfp += sourceXstep;
			}

			if (mask != 0x80)
			{
				*out = buffer;
			}
		}
	}

	lineOutput.Commit();
}

void PngDecoder::GetSourcePixel(uint8_t* sourceRow, uint16_t x, uint8_t& red, uint8_t& green, uint8_t& blue, uint8_t& alpha)
{
	alpha = 255;

	switch (colourType)
	{
	case 0:
	{
		uint16_t sample;

		if (bitDepth == 8)
		{
			sample = sourceRow[x];
			red = green = blue = (uint8_t)sample;
		}
		else if (bitDepth == 16)
		{
			uint16_t offset = (uint16_t)(x << 1);
			sample = (uint16_t)(((uint16_t)sourceRow[offset] << 8) | sourceRow[offset + 1]);
			red = green = blue = sourceRow[offset];
		}
		else
		{
			sample = GetPackedSample(sourceRow, x, bitDepth);

			if (bitDepth == 4)
			{
				uint8_t s = (uint8_t)sample;
				red = green = blue = (uint8_t)((s << 4) | s);
			}
			else if (bitDepth == 2)
			{
				uint8_t s = (uint8_t)sample;
				red = green = blue = (uint8_t)((s << 6) | (s << 4) | (s << 2) | s);
			}
			else
			{
				red = green = blue = sample ? 255 : 0;
			}
		}

		if (hasTransparentColour && sample == transparentGrey)
		{
			alpha = 0;
		}
	}
	break;

	case 2:
		{
			if (bitDepth == 16)
			{
				uint16_t offset = (uint16_t)((uint32_t)x * 6);
				uint8_t* pixel = sourceRow + offset;

				uint16_t r16 = (uint16_t)(((uint16_t)pixel[0] << 8) | pixel[1]);
				uint16_t g16 = (uint16_t)(((uint16_t)pixel[2] << 8) | pixel[3]);
				uint16_t b16 = (uint16_t)(((uint16_t)pixel[4] << 8) | pixel[5]);

				red = pixel[0];
				green = pixel[2];
				blue = pixel[4];

				if (hasTransparentColour &&
					r16 == transparentRed &&
					g16 == transparentGreen &&
					b16 == transparentBlue)
				{
					alpha = 0;
				}
			}
			else
			{
				uint16_t offset = (uint16_t)((uint32_t)x * 3);
				uint8_t* pixel = sourceRow + offset;

				red = pixel[0];
				green = pixel[1];
				blue = pixel[2];

				if (hasTransparentColour &&
					transparentRed <= 255 && transparentGreen <= 255 && transparentBlue <= 255 &&
					red == transparentRed && green == transparentGreen && blue == transparentBlue)
				{
					alpha = 0;
				}
			}
		}
		break;

	case 3:
		{
			uint8_t index = bitDepth == 8 ? sourceRow[x] : GetPackedSample(sourceRow, x, bitDepth);

			if (index < paletteEntries)
			{
				red = palette[index * 3];
				green = palette[index * 3 + 1];
				blue = palette[index * 3 + 2];
				alpha = paletteAlpha[index];
			}
			else
			{
				red = green = blue = 0;
				alpha = 255;
			}
		}
		break;

	case 4:
		{
			if (bitDepth == 16)
			{
				uint16_t offset = (uint16_t)((uint32_t)x * 4);
				uint8_t* pixel = sourceRow + offset;

				red = green = blue = pixel[0];
				alpha = pixel[2];
			}
			else
			{
				uint16_t offset = (uint16_t)((uint32_t)x * 2);
				uint8_t* pixel = sourceRow + offset;

				red = green = blue = pixel[0];
				alpha = pixel[1];
			}
		}
		break;

	case 6:
	default:
		{
			if (bitDepth == 16)
			{
				uint16_t offset = (uint16_t)((uint32_t)x * 8);
				uint8_t* pixel = sourceRow + offset;

				red = pixel[0];
				green = pixel[2];
				blue = pixel[4];
				alpha = pixel[6];
			}
			else
			{
				uint16_t offset = (uint16_t)((uint32_t)x * 4);
				uint8_t* pixel = sourceRow + offset;

				red = pixel[0];
				green = pixel[1];
				blue = pixel[2];
				alpha = pixel[3];
			}
		}
		break;
	}
}

uint8_t PngDecoder::GetPackedSample(uint8_t* sourceRow, uint16_t x, uint8_t depth)
{
	uint32_t bit = (uint32_t)x * depth;
	uint8_t byteValue = sourceRow[bit >> 3];
	uint8_t shift = (uint8_t)(8 - depth - (bit & 7));
	uint8_t mask = (uint8_t)((1 << depth) - 1);
	return (uint8_t)((byteValue >> shift) & mask);
}

 



uint8_t PngDecoder::MapColour(uint8_t red, uint8_t green, uint8_t blue, int dither)
{
	int r = red + dither;
	int g = green + dither;
	int b = blue + dither;

	if (r < 0)
	{
		r = 0;
	}
	else if (r > 255)
	{
		r = 255;
	}

	if (g < 0)
	{
		g = 0;
	}
	else if (g > 255)
	{
		g = 255;
	}

	if (b < 0)
	{
		b = 0;
	}
	else if (b > 255)
	{
		b = 255;
	}

	return Platform::video->paletteLUT[RGB332(r, g, b)];
}
