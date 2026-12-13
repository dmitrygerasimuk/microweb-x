#ifndef _IMGNODE_H_
#define _IMGNODE_H_

#include "../Node.h"
#include "../Image/Image.h"
#include "../Memory/MemBlock.h"

class ImageNode: public NodeHandler
{
public:
	enum State
	{
		WaitingToDownload,
		DeterminingFormat,
		DownloadingDimensions,
		FinishedDownloadingDimensions,
		DownloadingContent,
		FinishedDownloadingContent,
		ErrorDownloading
	};

	class Data : public Node
	{
	public:
		Data() : Node(Node::Image), state(WaitingToDownload), isMap(false), hasAltSibling(false) {}
		bool HasDimensions() { return image.width > 0 && image.height > 0; }
		bool AreDimensionsLocked() { return state == DownloadingContent || state == FinishedDownloadingContent || state == ErrorDownloading; }
		bool IsBrokenImageWithoutDimensions();
		bool HasSource() const { return source.IsAllocated(); }
		bool HasAltText() const { return altText.IsAllocated(); }
		const char* GetSource() { return source.GetDebug<char*>(__FILE__, __LINE__); }
		char* GetAltText() { return altText.GetDebug<char*>(__FILE__, __LINE__); }
		bool SetSource(const char* inSource);
		bool SetAltText(const char* inAltText);

		::Image image;
		State state;
		bool isMap : 1;
		bool hasAltSibling : 1;

		ExplicitDimension explicitWidth;
		ExplicitDimension explicitHeight;

	private:
		MemBlockHandle source;
		MemBlockHandle altText;
	};

	static ImageNode::Data* Construct(Allocator& allocator);
	ImageNode();
	static bool ShouldLoadDimensionsWhenImagesDisabled(Node* node);
	virtual void Draw(DrawContext& context, Node* element) override;
	virtual void BeginLayoutContext(Layout& layout, Node* node) override;
	virtual void GenerateLayout(Layout& layout, Node* node) override;

	virtual void LoadContent(Node* node, struct LoadTask& loadTask) override;
	virtual bool ParseContent(Node* node, char* buffer, size_t count) override;
	virtual void FinishContent(Node* node, struct LoadTask& loadTask) override;

	virtual bool CanPick(Node* node) override { return true; }

	void ImageLoadError(Node* node);

private:
	enum JpegDimensionScanState
	{
		JpegDimStartFF,
		JpegDimStartD8,
		JpegDimFindMarker,
		JpegDimMarker,
		JpegDimLengthHigh,
		JpegDimLengthLow,
		JpegDimSkipSegment,
		JpegDimSofPrecision,
		JpegDimSofHeightHigh,
		JpegDimSofHeightLow,
		JpegDimSofWidthHigh,
		JpegDimSofWidthLow,
		JpegDimDone,
		JpegDimError
	};

	enum JpegDimensionScanResult
	{
		JpegDimScanning,
		JpegDimSuccess,
		JpegDimFailure
	};

	void ResetJpegDimensionScanner();
	uint8_t ScanJpegDimensions(Image* image, uint8_t* buffer, size_t count);
	void FinishImageLoadSuccess(Node* node);

	int lastLinesDecoded;
	uint8_t jpegDimensionState;
	uint8_t jpegDimensionMarker;
	uint16_t jpegDimensionSegmentLeft;
	uint16_t jpegDimensionWidth;
	uint16_t jpegDimensionHeight;
};

#endif
