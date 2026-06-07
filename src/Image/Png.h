#ifndef _PNG_H_
#define _PNG_H_

#include "Decoder.h"
#include "../Memory/MemBlock.h"

#define PNG_SIGNATURE_LENGTH 8
#define PNG_COMPRESSED_PADDING 4
#define PNG_MAX_COMPRESSED_SIZE 262144UL
#define PNG_IDAT_CHUNK_SIZE 1024U
#define PNG_COMPRESSED_READ_CACHE_SIZE 1024U

class PngDecoder : public ImageDecoder
{
public:
	PngDecoder();
	virtual ~PngDecoder();
	virtual void Process(uint8_t* data, size_t dataLength) override;
	virtual bool NeedsProcessingTick() override;
	virtual bool RequestCancel() override;
	static void ReleaseSharedBuffers();

private:
	enum
	{
		MaxScaleWidth = 1024
	};

	enum InternalState
	{
		ParseSignature,
		ParseChunkHeader,
		ParseImageHeader,
		ParseChunkData,
		SkipChunkData,
		SkipChunkCRC
	};

	enum ChunkKind
	{
		ChunkOther,
		ChunkIHDR,
		ChunkPLTE,
		ChunkTRNS,
		ChunkIDAT,
		ChunkIEND
	};

#pragma pack(push, 1)
	struct ChunkHeader
	{
		uint32_be length;
		char type[4];
	};

	struct ImageHeader
	{
		uint32_be width;
		uint32_be height;
		uint8_t bitDepth;
		uint8_t colourType;
		uint8_t compressionMethod;
		uint8_t filterMethod;
		uint8_t interlaceMode;
	};
#pragma pack(pop)

	struct CompressedChunk
	{
		CompressedChunk* next;
		uint16_t size;
		uint8_t* data;
		MemBlockHandle dataBlock;
	};

	void SetError();
	void FinishSuccess();
	void Cleanup();
	bool BeginImage();
	bool AllocateOutputImage();
	bool ProcessChunkData(uint8_t** data, size_t& dataLength);
	bool ProcessPalette(uint8_t** data, size_t& dataLength);
	bool ProcessTransparency(uint8_t** data, size_t& dataLength);
	bool AppendIDAT(uint8_t* data, size_t length);
	bool AppendIDATChunk(uint8_t* data, size_t length);
	uint8_t* GetCompressedChunkData(CompressedChunk* chunk);
	bool BuildCompressedDataBuffer();
	bool DecodeImage();
	void FinishDecodeSuccess();
	void LogDecodeResult(const char* result, const char* reason, long code, long totalMs);
	bool IsStreamingDecode() const;
	void BuildXScaleBuffer();
	bool UnfilterScanlines(uint8_t* inflatedData);
	bool AllocateInflateBuffers();
	void FreeInflateBuffers();
	void ResetCompressedInput();
	bool FillCompressedReadCache();
	int ReadCompressedByte();
	static int InflateInputByte(void* userData);
	bool ConsumeInflatedByte(uint8_t byte);
	bool UnfilterCurrentRow(uint8_t filter);
	static int InflateOutputByte(uint8_t byte, void* userData);
	void EmitSourceRow(uint8_t* sourceRow, uint16_t sourceY);
	void EmitRow(uint8_t* sourceRow, int outputY);
	void GetSourcePixel(uint8_t* sourceRow, uint16_t x, uint8_t& red, uint8_t& green, uint8_t& blue, uint8_t& alpha);
	uint8_t GetPackedSample(uint8_t* sourceRow, uint16_t x, uint8_t depth);
	uint8_t MapColour(uint8_t red, uint8_t green, uint8_t blue, int dither, uint8_t* paletteLUT);

	InternalState internalState;
	ChunkKind chunkKind;

	uint8_t signature[PNG_SIGNATURE_LENGTH];
	ChunkHeader chunkHeader;
	ImageHeader imageHeader;

	uint32_t chunkRemaining;
	uint32_t chunkPosition;
	uint8_t crcRemaining;

	bool headerParsed;
	bool decoded;
	bool decodeStarted;
	bool decodeStreaming;
	bool cancelRequested;
	bool seenIDAT;
	bool hasTransparentColour;
	bool xScaleReady;

	uint16_t sourceWidth;
	uint16_t sourceHeight;
	uint16_t rowBytes;
	uint32_t inflatedSize;
	uint8_t bitDepth;
	uint8_t colourType;
	uint8_t channels;
	uint8_t filterBytesPerPixel;

	uint8_t palette[256 * 3];
	uint8_t paletteAlpha[256];
	uint16_t paletteEntries;
	uint16_t alphaEntries;
	uint16_t transparentGrey;
	uint16_t transparentRed;
	uint16_t transparentGreen;
	uint16_t transparentBlue;

	uint8_t* compressedData;
	uint32_t compressedSize;
	uint32_t compressedCapacity;
	CompressedChunk* compressedFirstChunk;
	CompressedChunk* compressedLastChunk;
	CompressedChunk* compressedReadChunk;
	uint16_t compressedReadOffset;
	uint8_t compressedReadCache[PNG_COMPRESSED_READ_CACHE_SIZE];
	uint16_t compressedReadCacheOffset;
	uint16_t compressedReadCacheSize;
	uint8_t compressedReadPadding;

	uint8_t* rowBuffer;
	uint8_t* prevRowBuffer;
	uint8_t* inflateHistory;
	uint16_t xScaleBuffer[MaxScaleWidth];
	uint16_t streamRowBytesRead;
	uint16_t streamSourceY;
	uint16_t streamRowsThisTick;
	uint8_t streamFilter;
	long decodeTicks;
};

#endif
