#include "Jpeg.h"
#include "Image.h"
#include "../Colour.h"
#include "../Platform.h"
#include "../App.h"
#include "../Memory/Memory.h"
#include "../Memory/MemoryLog.h"
#include <memory.h>
#include <stdio.h>

#if defined(MW_DEBUG_MEMORY_LOG) || ENABLE_NETWORK_STATS
#define JPEG_LOG_TIMING 1
#include <time.h>
#else
#define JPEG_LOG_TIMING 0
#endif

#ifdef _WIN32
#define JPEG_DEBUG(...) printf(__VA_ARGS__)
#else
#define JPEG_DEBUG(...)
#endif

#if JPEG_LOG_TIMING
static long TicksToMs(clock_t ticks)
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

static inline uint8_t MapColourWithOffset(uint8_t red, uint8_t green, uint8_t blue, int offset, uint8_t* paletteLUT)
{
	int r = red + offset;
	int g = green + offset;
	int b = blue + offset;

	if (r < 0) r = 0;
	if (g < 0) g = 0;
	if (b < 0) b = 0;
	if (r > 255) r = 255;
	if (g > 255) g = 255;
	if (b > 255) b = 255;

	return paletteLUT[RGB332((uint8_t)r, (uint8_t)g, (uint8_t)b)];
}

static inline uint8_t MapColourFast(uint8_t red, uint8_t green, uint8_t blue, uint8_t* paletteLUT)
{
	return paletteLUT[RGB332(red, green, blue)];
}

static inline uint16_t ScaleCeil(uint32_t value, uint16_t numerator, uint16_t denominator)
{
	return (uint16_t)(((value * numerator) + denominator - 1) / denominator);
}

JpegDecoder::JpegDecoder()
	: inputChunkCount(0)
	, inputSize(0)
	, readOffset(0)
	, sawFF(false)
	, sawEOI(false)
	, prepared(false)
	, decoded(false)
	, decodeStarted(false)
	, cancelRequested(false)
	, prepareTicks(0)
	, decodeTicks(0)
	, sourceWidth(0)
	, sourceHeight(0)
	, decompWidth(0)
	, decompHeight(0)
	, activeScale(0)
	, nativeOutputBytes(3)
	, xScaleReady(false)
{
	for (int i = 0; i < MaxInputChunks; i++)
	{
		inputChunkSizes[i] = 0;
	}
}

bool JpegDecoder::NeedsProcessingTick()
{
	return state == ImageDecoder::Decoding && sawEOI && decodeStarted && !decoded;
}

bool JpegDecoder::RequestCancel()
{
	if (!NeedsProcessingTick())
	{
		return false;
	}

	cancelRequested = true;
	return true;
}

void JpegDecoder::Process(uint8_t* data, size_t dataLength)
{
	if (state != ImageDecoder::Decoding)
	{
		return;
	}

	if (dataLength && !AppendInput(data, dataLength))
	{
		SetError(JDR_MEM1);
		return;
	}

	if (onlyDownloadDimensions)
	{
		TryReadDimensions();
		return;
	}

	if (!prepared)
	{
		if (!TryPrepare())
		{
			return;
		}
	}

	if (!onlyDownloadDimensions && !decoded && sawEOI)
	{
		DecodeImage();
	}
}

bool JpegDecoder::AppendInput(uint8_t* data, size_t dataLength)
{
	while (dataLength > 0)
	{
		if (inputChunkCount == 0 || inputChunkSizes[inputChunkCount - 1] >= InputChunkSize)
		{
			if (inputChunkCount >= MaxInputChunks)
			{
				MemoryDebugLog("JPEG input too large: bytes=%lu chunks=%u",
					(unsigned long)inputSize, (unsigned)inputChunkCount);
				JPEG_DEBUG("JPEG input too large\n");
				return false;
			}

			inputChunks[inputChunkCount] = MemoryManager::pageBlockAllocator.Allocate(InputChunkSize);
			if (!inputChunks[inputChunkCount].IsAllocated())
			{
				MemoryDebugLog("JPEG input chunk alloc failed: chunk=%u bytes=%lu",
					(unsigned)inputChunkCount, (unsigned long)inputSize);
				JPEG_DEBUG("JPEG input chunk alloc failed\n");
				return false;
			}
			inputChunkSizes[inputChunkCount] = 0;
			inputChunkCount++;
		}

		uint16_t chunkIndex = (uint16_t)(inputChunkCount - 1);
		uint16_t chunkUsed = inputChunkSizes[chunkIndex];
		size_t copyBytes = InputChunkSize - chunkUsed;
		if (copyBytes > dataLength)
		{
			copyBytes = dataLength;
		}

		uint8_t* chunk = inputChunks[chunkIndex].GetDebug<uint8_t*>(__FILE__, __LINE__);
		if (!chunk)
		{
			return false;
		}
		memcpy(chunk + chunkUsed, data, copyBytes);
		inputChunks[chunkIndex].Commit();

		for (size_t i = 0; i < copyBytes; i++)
		{
			uint8_t b = data[i];
			if (sawFF && b == 0xd9)
			{
				sawEOI = true;
			}
			sawFF = b == 0xff;
		}

		inputChunkSizes[chunkIndex] = (uint16_t)(chunkUsed + copyBytes);
		inputSize += (uint32_t)copyBytes;
		data += copyBytes;
		dataLength -= copyBytes;
	}

	return true;
}

bool JpegDecoder::GetInputByte(uint32_t offset, uint8_t& value)
{
	uint16_t chunkIndex;
	uint16_t chunkOffset;
	uint8_t* chunk;

	if (offset >= inputSize)
	{
		return false;
	}

	chunkIndex = (uint16_t)(offset / InputChunkSize);
	chunkOffset = (uint16_t)(offset % InputChunkSize);
	if (chunkIndex >= inputChunkCount || chunkOffset >= inputChunkSizes[chunkIndex])
	{
		return false;
	}

	chunk = inputChunks[chunkIndex].GetDebug<uint8_t*>(__FILE__, __LINE__);
	if (!chunk)
	{
		return false;
	}

	value = chunk[chunkOffset];
	return true;
}

static bool IsJpegStartOfFrame(uint8_t marker)
{
	return (marker >= 0xc0 && marker <= 0xc3)
		|| (marker >= 0xc5 && marker <= 0xc7)
		|| (marker >= 0xc9 && marker <= 0xcb)
		|| (marker >= 0xcd && marker <= 0xcf);
}

bool JpegDecoder::TryReadDimensions()
{
	uint8_t b0, b1;
	uint32_t offset = 2;

	if (inputSize < 2)
	{
		return false;
	}

	if (!GetInputByte(0, b0) || !GetInputByte(1, b1) || b0 != 0xff || b1 != 0xd8)
	{
		SetError(JDR_FMT1);
		return false;
	}

	while (offset + 1 < inputSize)
	{
		uint8_t marker;

		do
		{
			if (!GetInputByte(offset, b0))
			{
				return false;
			}
			offset++;
		}
		while (b0 != 0xff && offset < inputSize);

		if (b0 != 0xff)
		{
			break;
		}

		do
		{
			if (!GetInputByte(offset, marker))
			{
				return false;
			}
			offset++;
		}
		while (marker == 0xff && offset < inputSize);

		if (marker == 0xff)
		{
			return false;
		}
		if (marker == 0x00)
		{
			continue;
		}
		if (marker == 0xd9)
		{
			SetError(JDR_FMT1);
			return false;
		}
		if (marker == 0xd8 || marker == 0x01 || (marker >= 0xd0 && marker <= 0xd7))
		{
			continue;
		}

		if (offset + 1 >= inputSize)
		{
			return false;
		}
		if (!GetInputByte(offset, b0) || !GetInputByte(offset + 1, b1))
		{
			return false;
		}

		uint16_t segmentLength = (uint16_t)(((uint16_t)b0 << 8) | b1);
		if (segmentLength < 2)
		{
			SetError(JDR_FMT1);
			return false;
		}

		if (IsJpegStartOfFrame(marker))
		{
			uint8_t heightHigh, heightLow, widthHigh, widthLow;
			uint16_t width, height;

			if (segmentLength < 7)
			{
				SetError(JDR_FMT1);
				return false;
			}
			if (offset + 6 >= inputSize)
			{
				return false;
			}
			if (!GetInputByte(offset + 3, heightHigh) || !GetInputByte(offset + 4, heightLow)
				|| !GetInputByte(offset + 5, widthHigh) || !GetInputByte(offset + 6, widthLow))
			{
				return false;
			}

			height = (uint16_t)(((uint16_t)heightHigh << 8) | heightLow);
			width = (uint16_t)(((uint16_t)widthHigh << 8) | widthLow);
			if (width == 0 || height == 0)
			{
				SetError(JDR_FMT1);
				return false;
			}

			sourceWidth = width;
			sourceHeight = height;
			CalculateImageDimensions(sourceWidth, sourceHeight);
			prepared = true;
			state = ImageDecoder::Success;
			MemoryDebugLog("JPEG dimensions ok src=%ux%u out=%ux%u bytes=%lu marker=%02x",
				(unsigned)sourceWidth, (unsigned)sourceHeight,
				(unsigned)outputImage->width, (unsigned)outputImage->height,
				(unsigned long)inputSize, (unsigned)marker);
			return true;
		}

		offset += segmentLength;
	}

	if (sawEOI)
	{
		SetError(JDR_FMT1);
	}
	return false;
}

size_t JpegDecoder::ReadInput(uint8_t* buffer, size_t bytes)
{
	if (readOffset >= inputSize)
	{
		return 0;
	}

	uint32_t available = inputSize - readOffset;
	if (bytes > available)
	{
		bytes = (size_t)available;
	}

	size_t done = 0;
	while (done < bytes)
	{
		uint16_t chunkIndex = (uint16_t)(readOffset / InputChunkSize);
		uint16_t chunkOffset = (uint16_t)(readOffset % InputChunkSize);
		size_t chunkAvailable = inputChunkSizes[chunkIndex] - chunkOffset;
		size_t take = bytes - done;
		if (take > chunkAvailable)
		{
			take = chunkAvailable;
		}

		if (buffer)
		{
			uint8_t* chunk = inputChunks[chunkIndex].GetDebug<uint8_t*>(__FILE__, __LINE__);
			if (!chunk)
			{
				return done;
			}
			memcpy(buffer + done, chunk + chunkOffset, take);
		}

		readOffset += (uint32_t)take;
		done += take;
	}

	return done;
}

bool JpegDecoder::TryPrepare()
{
	JDEC jd;
	memset(&jd, 0, sizeof(jd));
	readOffset = 0;

	JRESULT result = jd_prepare(&jd, InputCallback, workArea, WorkAreaSize, this);
	if (result != JDR_OK)
	{
		if (sawEOI || result == JDR_MEM1 || result == JDR_MEM2 || result == JDR_PAR)
		{
			SetError(result);
		}
		return false;
	}

	sourceWidth = jd.width;
	sourceHeight = jd.height;
	CalculateImageDimensions(sourceWidth, sourceHeight);
	prepared = true;

	MemoryDebugLog("JPEG prepare ok src=%ux%u out=%ux%u bytes=%lu pool=%u work=%u dimsOnly=%d",
		(unsigned)sourceWidth, (unsigned)sourceHeight,
		(unsigned)outputImage->width, (unsigned)outputImage->height,
		(unsigned long)inputSize, (unsigned)jd.sz_pool, (unsigned)WorkAreaSize, (int)onlyDownloadDimensions);
	JPEG_DEBUG("JPEG prepare ok src=%u x %u out=%u x %u\n",
		(unsigned)sourceWidth, (unsigned)sourceHeight,
		(unsigned)outputImage->width, (unsigned)outputImage->height);

	if (onlyDownloadDimensions)
	{
		state = ImageDecoder::Success;
		return true;
	}

	if (!AllocateOutputImage())
	{
		SetError(JDR_MEM1);
		return false;
	}

	return true;
}

bool JpegDecoder::AllocateOutputImage()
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
			memset(pixels, outputImage->bpp == 1 ? 0xff : 0, outputImage->pitch);
			line.Commit();
		}
	}

	return true;
}

bool JpegDecoder::DecodeImage()
{
	JRESULT result;
#if JPEG_LOG_TIMING
	clock_t stepStartTime;
#endif

	if (!decodeStarted)
	{
#if JPEG_LOG_TIMING
		clock_t prepareStartTime = clock();
#endif
		memset(&jd, 0, sizeof(jd));
		readOffset = 0;
		result = jd_prepare(&jd, InputCallback, workArea, WorkAreaSize, this);
#if JPEG_LOG_TIMING
		prepareTicks = (long)(clock() - prepareStartTime);
#endif
		if (result != JDR_OK)
		{
			SetError(result);
			return false;
		}

		activeScale = ChooseScale();
		{
			decompWidth = (uint16_t)(sourceWidth >> activeScale);
			decompHeight = (uint16_t)(sourceHeight >> activeScale);
			if (decompWidth == 0)
			{
				decompWidth = 1;
			}
			if (decompHeight == 0)
			{
				decompHeight = 1;
			}
		}
		xScaleReady = false;
		BuildXScaleBuffer();
		nativeOutputBytes = 3;
		jd.outfmt = JD_OUT_RGB888;
		if (outputImage->bpp == 1)
		{
			jd.outfmt = JD_OUT_GRAY8;
			nativeOutputBytes = 1;
		}
		else if (App::config.fastJpegPalette && (activeScale == 0 || activeScale == 3))
		{
			jd.outfmt = JD_OUT_RGB332;
			nativeOutputBytes = 1;
		}

		decodeStarted = true;
		MemoryDebugLog("JPEG decode begin scale=%u decomp=%ux%u out=%ux%u bytes=%lu fast=%u tblclip=%u palettefast=%d outfmt=%u prepMs=%ld",
			(unsigned)activeScale, (unsigned)decompWidth, (unsigned)decompHeight,
			(unsigned)outputImage->width, (unsigned)outputImage->height, (unsigned long)inputSize,
			(unsigned)JD_FASTDECODE, (unsigned)JD_TBLCLIP, (int)App::config.fastJpegPalette,
			(unsigned)jd.outfmt, TicksToMs(prepareTicks));
		JPEG_DEBUG("JPEG decode begin scale=%u\n", (unsigned)activeScale);
	}

#if JPEG_LOG_TIMING
	stepStartTime = clock();
#endif
	result = jd_decomp_step(&jd, OutputCallback, activeScale);
#if JPEG_LOG_TIMING
	decodeTicks += (long)(clock() - stepStartTime);
#endif
	if (result == JDR_CONT)
	{
		return true;
	}

	if (result != JDR_OK)
	{
		if (result == JDR_INTR && cancelRequested)
		{
			state = ImageDecoder::Cancelled;
			MemoryDebugLog("JPEG decode cancelled lines=%u bytes=%lu decodeMs=%ld totalMs=%ld",
				(unsigned)linesDecoded, (unsigned long)inputSize,
				TicksToMs(decodeTicks), TicksToMs(prepareTicks + decodeTicks));
			if (App::config.networkStats)
			{
				AppNetworkStatsLog("jpeg-decode result=cancel scale=%u src=%ux%u out=%ux%u bytes=%lu lines=%u decodeMs=%ld totalMs=%ld fast=%u tblclip=%u palettefast=%d outfmt=%u",
					(unsigned)activeScale, (unsigned)sourceWidth, (unsigned)sourceHeight,
					(unsigned)outputImage->width, (unsigned)outputImage->height,
					(unsigned long)inputSize, (unsigned)linesDecoded,
					TicksToMs(decodeTicks), TicksToMs(prepareTicks + decodeTicks),
					(unsigned)JD_FASTDECODE, (unsigned)JD_TBLCLIP, (int)App::config.fastJpegPalette,
					(unsigned)jd.outfmt);
			}
			return false;
		}
		SetError(result);
		return false;
	}

	decoded = true;
	linesDecoded = outputImage->height;
	state = ImageDecoder::Success;
	MemoryDebugLog("JPEG decode ok lines=%u decodeMs=%ld totalMs=%ld",
		(unsigned)linesDecoded, TicksToMs(decodeTicks), TicksToMs(prepareTicks + decodeTicks));
	if (App::config.networkStats)
	{
		AppNetworkStatsLog("jpeg-decode result=ok scale=%u src=%ux%u out=%ux%u bytes=%lu lines=%u decodeMs=%ld totalMs=%ld fast=%u tblclip=%u palettefast=%d outfmt=%u",
			(unsigned)activeScale, (unsigned)sourceWidth, (unsigned)sourceHeight,
			(unsigned)outputImage->width, (unsigned)outputImage->height,
			(unsigned long)inputSize, (unsigned)linesDecoded,
			TicksToMs(decodeTicks), TicksToMs(prepareTicks + decodeTicks),
			(unsigned)JD_FASTDECODE, (unsigned)JD_TBLCLIP, (int)App::config.fastJpegPalette,
			(unsigned)jd.outfmt);
	}
	JPEG_DEBUG("JPEG decode ok\n");
	return true;
}

uint8_t JpegDecoder::ChooseScale()
{
	uint8_t best = 0;

	for (uint8_t scale = 1; scale <= 3; scale++)
	{
		uint16_t scaledWidth = (uint16_t)(sourceWidth >> scale);
		uint16_t scaledHeight = (uint16_t)(sourceHeight >> scale);

		if (scaledWidth >= outputImage->width && scaledHeight >= outputImage->height)
		{
			best = scale;
		}
	}

	return best;
}

void JpegDecoder::BuildXScaleBuffer()
{
	if (outputImage->width > MaxScaleWidth)
	{
		return;
	}

	uint16_t srcX = 0;
	uint16_t err = 0;
	uint16_t outW = outputImage->width;
	uint16_t srcW = decompWidth;

	for (uint16_t x = 0; x < outW; x++)
	{
		xScaleBuffer[x] = srcX;

		err += srcW;
		while (err >= outW)
		{
			err -= outW;
			srcX++;
		}
	}

	xScaleReady = true;
}

inline uint8_t JpegDecoder::MapColour(uint8_t red, uint8_t green, uint8_t blue, uint8_t ditherIndex)
{
	return MapColourWithOffset(red, green, blue, colourDitherMatrix[ditherIndex], Platform::video->paletteLUT);
}

void JpegDecoder::EmitRect(uint8_t* bitmap, JRECT* rect)
{
	uint16_t rectWidth = (uint16_t)(rect->right - rect->left + 1);
	uint16_t outputWidth = outputImage->width;
	uint16_t outputHeight = outputImage->height;
	uint16_t outX1;
	uint16_t outX2;
	uint8_t outputBpp = outputImage->bpp;
	uint8_t* paletteLUT = Platform::video->paletteLUT;
	uint8_t bytesPerSourcePixel = nativeOutputBytes;
	uint16_t sourceRowStride = (uint16_t)(rectWidth * bytesPerSourcePixel);
	uint8_t* rowBitmap = bitmap;
	bool fastPalette = App::config.fastJpegPalette;

	if (decompWidth == outputWidth && decompHeight == outputHeight)
	{
		EmitRectDirect(bitmap, rect);
		return;
	}

	outX1 = ScaleCeil(rect->left, outputWidth, decompWidth);
	outX2 = ScaleCeil((uint32_t)rect->right + 1, outputWidth, decompWidth);
	if (outX2 > outputWidth)
	{
		outX2 = outputWidth;
	}
	if (outX1 >= outX2)
	{
		return;
	}

	for (uint16_t srcY = rect->top; srcY <= rect->bottom; srcY++)
	{
		uint16_t outY1 = ScaleCeil(srcY, outputHeight, decompHeight);
		uint16_t outY2 = ScaleCeil((uint32_t)srcY + 1, outputHeight, decompHeight);
		uint8_t* srcRow = rowBitmap;
		rowBitmap += sourceRowStride;
		if (outY2 > outputHeight)
		{
			outY2 = outputHeight;
		}

		for (uint16_t outY = outY1; outY < outY2; outY++)
		{
			MemBlockHandle* lines = outputImage->lines.GetDebug<MemBlockHandle*>(__FILE__, __LINE__);
			MemBlockHandle lineOutput = lines[outY];
			uint8_t* output = lineOutput.GetDebug<uint8_t*>(__FILE__, __LINE__);
			if (!output)
			{
				continue;
			}

			if (outputBpp == 8)
			{
				if (bytesPerSourcePixel == 1)
				{
					if (xScaleReady)
					{
						for (uint16_t outX = outX1; outX < outX2; outX++)
						{
							uint16_t srcX = xScaleBuffer[outX];
							if (srcX >= rect->left && srcX <= rect->right)
							{
								output[outX] = paletteLUT[srcRow[srcX - rect->left]];
							}
						}
					}
					else
					{
						uint32_t xAcc = (uint32_t)outX1 * decompWidth;
						uint16_t srcX = (uint16_t)(xAcc / outputWidth);
						uint32_t xError = xAcc - (uint32_t)srcX * outputWidth;
						for (uint16_t outX = outX1; outX < outX2; outX++)
						{
							if (srcX >= rect->left && srcX <= rect->right)
							{
								output[outX] = paletteLUT[srcRow[srcX - rect->left]];
							}

							xError += decompWidth;
							while (xError >= outputWidth)
							{
								xError -= outputWidth;
								srcX++;
							}
						}
					}
				}
				else if (xScaleReady)
				{
					if (fastPalette)
					{
						for (uint16_t outX = outX1; outX < outX2; outX++)
						{
							uint16_t srcX = xScaleBuffer[outX];
							if (srcX < rect->left || srcX > rect->right)
							{
								continue;
							}

							uint8_t* rgb = srcRow + (uint16_t)(srcX - rect->left) * 3;
							output[outX] = MapColourFast(rgb[0], rgb[1], rgb[2], paletteLUT);
						}
					}
					else
					{
						const int8_t* ditherRow = colourDitherMatrix + ((outY & 3) << 2);
						for (uint16_t outX = outX1; outX < outX2; outX++)
						{
							uint16_t srcX = xScaleBuffer[outX];
							if (srcX < rect->left || srcX > rect->right)
							{
								continue;
							}

							uint8_t* rgb = srcRow + (uint16_t)(srcX - rect->left) * 3;
							output[outX] = MapColourWithOffset(rgb[0], rgb[1], rgb[2], ditherRow[outX & 3], paletteLUT);
						}
					}
				}
				else
				{
					uint32_t xAcc = (uint32_t)outX1 * decompWidth;
					uint16_t srcX = (uint16_t)(xAcc / outputWidth);
					uint32_t xError = xAcc - (uint32_t)srcX * outputWidth;
					if (fastPalette)
					{
						for (uint16_t outX = outX1; outX < outX2; outX++)
						{
							if (srcX >= rect->left && srcX <= rect->right)
							{
								uint8_t* rgb = srcRow + (uint16_t)(srcX - rect->left) * 3;
								output[outX] = MapColourFast(rgb[0], rgb[1], rgb[2], paletteLUT);
							}

							xError += decompWidth;
							while (xError >= outputWidth)
							{
								xError -= outputWidth;
								srcX++;
							}
						}
					}
					else
					{
						const int8_t* ditherRow = colourDitherMatrix + ((outY & 3) << 2);
						for (uint16_t outX = outX1; outX < outX2; outX++)
						{
							if (srcX >= rect->left && srcX <= rect->right)
							{
								uint8_t* rgb = srcRow + (uint16_t)(srcX - rect->left) * 3;
								output[outX] = MapColourWithOffset(rgb[0], rgb[1], rgb[2], ditherRow[outX & 3], paletteLUT);
							}

							xError += decompWidth;
							while (xError >= outputWidth)
							{
								xError -= outputWidth;
								srcX++;
							}
						}
					}
				}
			}
			else
			{
				const uint8_t* ditherPattern = greyDitherMatrix + 16 * (outY & 15);
				if (xScaleReady)
				{
					for (uint16_t outX = outX1; outX < outX2; outX++)
					{
						uint16_t srcX = xScaleBuffer[outX];
						if (srcX < rect->left || srcX > rect->right)
						{
							continue;
						}

						uint8_t* src = srcRow + (uint16_t)(srcX - rect->left) * bytesPerSourcePixel;
						uint8_t grey = bytesPerSourcePixel == 1 ? src[0] : (uint8_t)RGB_TO_GREY(src[0], src[1], src[2]);
						uint8_t mask = (uint8_t)(0x80 >> (outX & 7));

						if (grey >= ditherPattern[outX & 15])
						{
							output[outX >> 3] |= mask;
						}
						else
						{
							output[outX >> 3] &= (uint8_t)~mask;
						}
					}
				}
				else
				{
					uint32_t xAcc = (uint32_t)outX1 * decompWidth;
					uint16_t srcX = (uint16_t)(xAcc / outputWidth);
					uint32_t xError = xAcc - (uint32_t)srcX * outputWidth;
					for (uint16_t outX = outX1; outX < outX2; outX++)
					{
						if (srcX >= rect->left && srcX <= rect->right)
						{
							uint8_t* src = srcRow + (uint16_t)(srcX - rect->left) * bytesPerSourcePixel;
							uint8_t grey = bytesPerSourcePixel == 1 ? src[0] : (uint8_t)RGB_TO_GREY(src[0], src[1], src[2]);
							uint8_t mask = (uint8_t)(0x80 >> (outX & 7));

							if (grey >= ditherPattern[outX & 15])
							{
								output[outX >> 3] |= mask;
							}
							else
							{
								output[outX >> 3] &= (uint8_t)~mask;
							}
						}

						xError += decompWidth;
						while (xError >= outputWidth)
						{
							xError -= outputWidth;
							srcX++;
						}
					}
				}
			}

			lineOutput.Commit();
			if (outY + 1 > linesDecoded)
			{
				linesDecoded = outY + 1;
			}
		}
	}
}

void JpegDecoder::EmitRectDirect(uint8_t* bitmap, JRECT* rect)
{
	uint16_t rectWidth = (uint16_t)(rect->right - rect->left + 1);
	uint16_t outputWidth = outputImage->width;
	uint16_t outputHeight = outputImage->height;
	uint16_t right = rect->right;
	uint8_t outputBpp = outputImage->bpp;
	uint8_t* paletteLUT = Platform::video->paletteLUT;
	uint8_t bytesPerSourcePixel = nativeOutputBytes;
	uint16_t sourceRowStride = (uint16_t)(rectWidth * bytesPerSourcePixel);
	uint8_t* rowBitmap = bitmap;
	bool fastPalette = App::config.fastJpegPalette;

	if (right >= outputWidth)
	{
		right = (uint16_t)(outputWidth - 1);
	}
	if (rect->left > right)
	{
		return;
	}

	for (uint16_t y = rect->top; y <= rect->bottom && y < outputHeight; y++)
	{
		MemBlockHandle* lines = outputImage->lines.GetDebug<MemBlockHandle*>(__FILE__, __LINE__);
		MemBlockHandle lineOutput = lines[y];
		uint8_t* output = lineOutput.GetDebug<uint8_t*>(__FILE__, __LINE__);
		uint8_t* src = rowBitmap;
		rowBitmap += sourceRowStride;

		if (!output)
		{
			continue;
		}

		if (outputBpp == 8)
		{
			if (bytesPerSourcePixel == 1)
			{
				for (uint16_t x = rect->left; x <= right; x++)
				{
					output[x] = paletteLUT[*src++];
				}
			}
			else if (fastPalette)
			{
				for (uint16_t x = rect->left; x <= right; x++)
				{
					output[x] = MapColourFast(src[0], src[1], src[2], paletteLUT);
					src += 3;
				}
			}
			else
			{
				const int8_t* ditherRow = colourDitherMatrix + ((y & 3) << 2);
				for (uint16_t x = rect->left; x <= right; x++)
				{
					output[x] = MapColourWithOffset(src[0], src[1], src[2], ditherRow[x & 3], paletteLUT);
					src += 3;
				}
			}
		}
		else
		{
			const uint8_t* ditherPattern = greyDitherMatrix + 16 * (y & 15);

			for (uint16_t x = rect->left; x <= right; x++)
			{
				uint8_t grey = bytesPerSourcePixel == 1 ? *src : (uint8_t)RGB_TO_GREY(src[0], src[1], src[2]);
				uint8_t mask = (uint8_t)(0x80 >> (x & 7));

				if (grey >= ditherPattern[x & 15])
				{
					output[x >> 3] |= mask;
				}
				else
				{
					output[x >> 3] &= (uint8_t)~mask;
				}

				src += bytesPerSourcePixel;
			}
		}

		lineOutput.Commit();
		if (y + 1 > linesDecoded)
		{
			linesDecoded = y + 1;
		}
	}
}

void JpegDecoder::SetError(JRESULT result)
{
	MemoryDebugLog("JPEG error result=%d bytes=%lu prepared=%d eoi=%d fast=%u work=%u",
		(int)result, (unsigned long)inputSize, (int)prepared, (int)sawEOI,
		(unsigned)JD_FASTDECODE, (unsigned)WorkAreaSize);
	if (App::config.networkStats)
	{
		AppNetworkStatsLog("jpeg-decode result=error code=%d bytes=%lu prepared=%d eoi=%d fast=%u tblclip=%u work=%u",
			(int)result, (unsigned long)inputSize, (int)prepared, (int)sawEOI,
			(unsigned)JD_FASTDECODE, (unsigned)JD_TBLCLIP, (unsigned)WorkAreaSize);
	}
	JPEG_DEBUG("JPEG error %d\n", (int)result);
	state = ImageDecoder::Error;
}

size_t JpegDecoder::InputCallback(JDEC* jd, uint8_t* buffer, size_t bytes)
{
	JpegDecoder* decoder = (JpegDecoder*)jd->device;
	return decoder->ReadInput(buffer, bytes);
}

int JpegDecoder::OutputCallback(JDEC* jd, void* bitmap, JRECT* rect)

{

	JpegDecoder* decoder = (JpegDecoder*)jd->device;
	if (decoder->cancelRequested)
	{
		return 0;
	}
	decoder->EmitRect((uint8_t*)bitmap, rect);
	return 1;

}
