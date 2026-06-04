#ifndef _JPEG_H_
#define _JPEG_H_

#include "Decoder.h"
#include "../Memory/MemBlock.h"
#include "../../lib/tjpgdec/src/tjpgd.h"

class JpegDecoder : public ImageDecoder
{
public:
	JpegDecoder();
	virtual void Process(uint8_t* data, size_t dataLength) override;
	virtual bool NeedsProcessingTick() override;
	virtual bool RequestCancel() override;

private:
	enum
	{
		InputChunkSize = 1024,
		MaxInputChunks = 512,
		MaxScaleWidth = 1024,
#if JD_FASTDECODE == 2
		WorkAreaExtra = 6144,
#elif JD_FASTDECODE >= 1
		WorkAreaExtra = 320,
#else
		WorkAreaExtra = 0,
#endif
		WorkAreaSize = 4096 + WorkAreaExtra
	};

	bool AppendInput(uint8_t* data, size_t dataLength);
	bool GetInputByte(uint32_t offset, uint8_t& value);
	bool TryReadDimensions();
	size_t ReadInput(uint8_t* buffer, size_t bytes);
	bool TryPrepare();
	bool AllocateOutputImage();
	bool DecodeImage();
	uint8_t ChooseScale();
	void BuildXScaleBuffer();
	void EmitRect(uint8_t* bitmap, JRECT* rect);
	void EmitRectDirect(uint8_t* bitmap, JRECT* rect);
	uint8_t MapColour(uint8_t red, uint8_t green, uint8_t blue, uint8_t ditherIndex);
	void SetError(JRESULT result);

	static size_t InputCallback(JDEC* jd, uint8_t* buffer, size_t bytes);
	static int OutputCallback(JDEC* jd, void* bitmap, JRECT* rect);

	MemBlockHandle inputChunks[MaxInputChunks];
	uint16_t inputChunkSizes[MaxInputChunks];
	uint16_t inputChunkCount;
	uint32_t inputSize;
	uint32_t readOffset;
	bool sawFF;
	bool sawEOI;
	bool prepared;
	bool decoded;
	bool decodeStarted;
	bool cancelRequested;
	long prepareTicks;
	long decodeTicks;

	uint16_t sourceWidth;
	uint16_t sourceHeight;
	uint16_t decompWidth;
	uint16_t decompHeight;
	uint8_t activeScale;
	uint8_t nativeOutputBytes;
	bool xScaleReady;
	uint16_t xScaleBuffer[MaxScaleWidth];
	JDEC jd;
	uint8_t workArea[WorkAreaSize];
};

#endif
