#include "../Platform.h"
#include "../Page.h"
#include "ImgNode.h"
#include "../Memory/Memory.h"
#include "../Layout.h"
#include "../Draw/Surface.h"
#include "../App.h"
#include "../Image/Decoder.h"
#include "../DataPack.h"
#include "../HTTP.h"
#include "../URL.h"
#include "../Memory/MemoryLog.h"
#include "Text.h"

#define IMAGE_PROGRESSIVE_REDRAW_LINES 64

static char imageSourceCompareScratch[MAX_URL_LENGTH];
static char imageAltTextScratch[MAX_URL_LENGTH];

static bool CanReuseImageState(ImageNode::Data* data)
{
	return data->state == ImageNode::FinishedDownloadingDimensions
		|| data->state == ImageNode::FinishedDownloadingContent;
}

static bool IsJpegSource(const char* source)
{
	if (!source)
	{
		return false;
	}

	const char* extension = source;
	const char* end = source + strlen(source);
	for (const char* c = source; c < end; c++)
	{
		if (*c == '?' || *c == '#')
		{
			end = c;
			break;
		}
	}

	extension = end;
	while (extension > source)
	{
		extension--;
		if (*extension == '.')
		{
			extension++;
			return ((end - extension) == 3 && !strnicmp(extension, "jpg", 3))
				|| ((end - extension) == 4 && !strnicmp(extension, "jpeg", 4));
		}
		if (*extension == '/' || *extension == '\\')
		{
			break;
		}
	}

	return false;
}

static bool CopyStringToScratch(char* scratch, size_t scratchSize, const char* value)
{
	if (!value || scratchSize == 0)
	{
		return false;
	}

	strncpy(scratch, value, scratchSize - 1);
	scratch[scratchSize - 1] = '\0';
	return true;
}

static bool ImageSourcesEqual(ImageNode::Data* a, ImageNode::Data* b)
{
	if (!a || !b || !a->HasSource() || !b->HasSource())
	{
		return false;
	}

	if (!CopyStringToScratch(imageSourceCompareScratch,
		sizeof(imageSourceCompareScratch),
		a->GetSource()))
	{
		return false;
	}

	const char* bSource = b->GetSource();
	return bSource && !strcmp(imageSourceCompareScratch, bSource);
}

static bool IsJpegStartOfFrameMarker(uint8_t marker)
{
	return (marker >= 0xc0 && marker <= 0xc3)
		|| (marker >= 0xc5 && marker <= 0xc7)
		|| (marker >= 0xc9 && marker <= 0xcb)
		|| (marker >= 0xcd && marker <= 0xcf);
}

static bool IsJpegLoad(ImageNode::Data* data, LoadTask& loadTask)
{
	if (loadTask.type == LoadTask::RemoteFile && loadTask.request)
	{
		const char* contentType = loadTask.request->GetContentType();
		if (contentType && !strnicmp(contentType, "image/jpeg", 10))
		{
			return true;
		}
	}

	return IsJpegSource(data ? data->GetSource() : nullptr);
}

ImageNode::ImageNode()
	: lastLinesDecoded(0)
	, jpegDimensionState(JpegDimStartFF)
	, jpegDimensionMarker(0)
	, jpegDimensionSegmentLeft(0)
	, jpegDimensionWidth(0)
	, jpegDimensionHeight(0)
{
}

bool ImageNode::Data::SetSource(const char* inSource)
{
	if (!inSource)
	{
		return true;
	}

	source = MemoryManager::pageBlockAllocator.AllocString(inSource);
	return source.IsAllocated();
}

bool ImageNode::Data::SetAltText(const char* inAltText)
{
	if (!inAltText)
	{
		return true;
	}

	altText = MemoryManager::pageBlockAllocator.AllocString(inAltText);
	return altText.IsAllocated();
}

void ImageNode::ResetJpegDimensionScanner()
{
	jpegDimensionState = JpegDimStartFF;
	jpegDimensionMarker = 0;
	jpegDimensionSegmentLeft = 0;
	jpegDimensionWidth = 0;
	jpegDimensionHeight = 0;
}

uint8_t ImageNode::ScanJpegDimensions(Image* image, uint8_t* buffer, size_t count)
{
	for (size_t i = 0; i < count; i++)
	{
		uint8_t b = buffer[i];

		switch ((JpegDimensionScanState)jpegDimensionState)
		{
		case JpegDimStartFF:
			jpegDimensionState = (b == 0xff) ? JpegDimStartD8 : JpegDimError;
			break;

		case JpegDimStartD8:
			jpegDimensionState = (b == 0xd8) ? JpegDimFindMarker : JpegDimError;
			break;

		case JpegDimFindMarker:
			if (b == 0xff)
			{
				jpegDimensionState = JpegDimMarker;
			}
			break;

		case JpegDimMarker:
			if (b == 0xff)
			{
				break;
			}
			if (b == 0x00)
			{
				jpegDimensionState = JpegDimFindMarker;
				break;
			}

			jpegDimensionMarker = b;
			if (b == 0xd9 || b == 0xda)
			{
				jpegDimensionState = JpegDimError;
			}
			else if (b == 0xd8 || b == 0x01 || (b >= 0xd0 && b <= 0xd7))
			{
				jpegDimensionState = JpegDimFindMarker;
			}
			else
			{
				jpegDimensionState = JpegDimLengthHigh;
			}
			break;

		case JpegDimLengthHigh:
			jpegDimensionSegmentLeft = ((uint16_t)b << 8);
			jpegDimensionState = JpegDimLengthLow;
			break;

		case JpegDimLengthLow:
			jpegDimensionSegmentLeft |= b;
			if (jpegDimensionSegmentLeft < 2)
			{
				jpegDimensionState = JpegDimError;
				break;
			}
			jpegDimensionSegmentLeft -= 2;
			if (IsJpegStartOfFrameMarker(jpegDimensionMarker))
			{
				jpegDimensionState = JpegDimSofPrecision;
			}
			else if (jpegDimensionSegmentLeft == 0)
			{
				jpegDimensionState = JpegDimFindMarker;
			}
			else
			{
				jpegDimensionState = JpegDimSkipSegment;
			}
			break;

		case JpegDimSkipSegment:
			if (jpegDimensionSegmentLeft > 0)
			{
				jpegDimensionSegmentLeft--;
			}
			if (jpegDimensionSegmentLeft == 0)
			{
				jpegDimensionState = JpegDimFindMarker;
			}
			break;

		case JpegDimSofPrecision:
			if (jpegDimensionSegmentLeft < 5)
			{
				jpegDimensionState = JpegDimError;
				break;
			}
			jpegDimensionSegmentLeft--;
			jpegDimensionState = JpegDimSofHeightHigh;
			break;

		case JpegDimSofHeightHigh:
			jpegDimensionHeight = ((uint16_t)b << 8);
			jpegDimensionSegmentLeft--;
			jpegDimensionState = JpegDimSofHeightLow;
			break;

		case JpegDimSofHeightLow:
			jpegDimensionHeight |= b;
			jpegDimensionSegmentLeft--;
			jpegDimensionState = JpegDimSofWidthHigh;
			break;

		case JpegDimSofWidthHigh:
			jpegDimensionWidth = ((uint16_t)b << 8);
			jpegDimensionSegmentLeft--;
			jpegDimensionState = JpegDimSofWidthLow;
			break;

		case JpegDimSofWidthLow:
			jpegDimensionWidth |= b;
			jpegDimensionSegmentLeft--;
			if (jpegDimensionWidth == 0 || jpegDimensionHeight == 0)
			{
				jpegDimensionState = JpegDimError;
				break;
			}

			ImageDecoder::CalculateImageDimensions(image, jpegDimensionWidth, jpegDimensionHeight);
			jpegDimensionState = JpegDimDone;
			MemoryDebugLog("JPEG dimensions ok src=%ux%u out=%ux%u light=1",
				(unsigned)jpegDimensionWidth, (unsigned)jpegDimensionHeight,
				(unsigned)image->width, (unsigned)image->height);
			return JpegDimSuccess;

		case JpegDimDone:
			return JpegDimSuccess;

		case JpegDimError:
			return JpegDimFailure;
		}

		if (jpegDimensionState == JpegDimError)
		{
			return JpegDimFailure;
		}
	}

	return jpegDimensionState == JpegDimDone ? JpegDimSuccess : JpegDimScanning;
}

static ImageDecoder* CreateDecoderForImageLoad(ImageNode::Data* data, LoadTask& loadTask)
{
	ImageDecoder* decoder = NULL;

	if (IsJpegLoad(data, loadTask))
	{
		if (!App::config.loadJpeg && !App::Get().IsShowingImage(data))
		{
			return NULL;
		}
		return ImageDecoder::Create(ImageDecoder::Jpeg);
	}

	if (loadTask.type == LoadTask::RemoteFile && loadTask.request)
	{
		const char* contentType = loadTask.request->GetContentType();
		if (contentType)
		{
			if (!strnicmp(contentType, "image/gif", 9))
			{
				return ImageDecoder::Create(ImageDecoder::Gif);
			}
			if (!strnicmp(contentType, "image/png", 9))
			{
				return ImageDecoder::Create(ImageDecoder::Png);
			}
		}
	}

	if (data && data->HasSource())
	{
		decoder = ImageDecoder::CreateFromExtension(data->GetSource());
	}
	return decoder;
}

static bool TryReuseImageContent(Node* node)
{
	ImageNode::Data* data = static_cast<ImageNode::Data*>(node);
	if (!data || !data->HasSource())
	{
		return false;
	}

	Node* root = App::Get().page.GetRootNode();
	for (Node* n = root; n; n = n->GetNextInTree())
	{
		if (n == node || n->type != Node::Image)
		{
			continue;
		}

		ImageNode::Data* otherData = static_cast<ImageNode::Data*>(n);
		if (!ImageSourcesEqual(data, otherData))
		{
			continue;
		}

		if (!CanReuseImageState(otherData))
		{
			continue;
		}
		if (data->HasDimensions() && otherData->state != ImageNode::FinishedDownloadingContent)
		{
			continue;
		}
		if (data->HasDimensions() && otherData->HasDimensions()
			&& (data->image.width != otherData->image.width || data->image.height != otherData->image.height))
		{
			continue;
		}

		data->image = otherData->image;
		data->state = otherData->state;
		if (data->state == ImageNode::FinishedDownloadingContent)
		{
			App::Get().pageRenderer.MarkNodeDirty(node);
		}
		return true;
	}

	return false;
}

void ImageNode::FinishImageLoadSuccess(Node* node)
{
	ImageNode::Data* data = static_cast<ImageNode::Data*>(node);

	if (data->state == ImageNode::DownloadingDimensions)
	{
		data->state = ImageNode::FinishedDownloadingDimensions;
	}
	else
	{
		data->state = ImageNode::FinishedDownloadingContent;
		App::Get().pageRenderer.MarkNodeDirty(node, lastLinesDecoded, node->size.y);
	}

	if (App::Get().IsShowingImage(node))
		return;

	// Loop through image nodes in case this image is used multiple times
	for (Node* n = node; n; n = n->GetNextInTree())
	{
		if (n->type == Node::Image)
		{
			ImageNode::Data* otherData = static_cast<ImageNode::Data*>(n);

			if (n != node && ImageSourcesEqual(data, otherData))
			{
				if (!otherData->HasDimensions() || (otherData->image.width == data->image.width && otherData->image.height == data->image.height))
				{
					otherData->image = data->image;
					otherData->state = data->state;

					if (data->state == ImageNode::FinishedDownloadingContent)
					{
						App::Get().pageRenderer.MarkNodeDirty(n);
					}
				}
			}
		}
	}
}

void ImageNode::Draw(DrawContext& context, Node* node)
{
	ImageNode::Data* data = static_cast<ImageNode::Data*>(node);
	//printf("--IMG [%d, %d]\n", node->anchor.x, node->anchor.y);
	uint8_t outlineColour = App::Get().page.colourScheme.textColour;
	bool drewProgressiveImage = false;

	if (data->state == ImageNode::FinishedDownloadingContent && data->image.lines.IsAllocated())
	{
		context.surface->BlitImage(context, &data->image, node->anchor.x, node->anchor.y);
	}
	else if (data->state == ImageNode::DownloadingContent)
	{
		ImageDecoder* decoder = ImageDecoder::Get();
		if (decoder && decoder->GetLinesDecoded() > 0)
		{
			context.surface->HLine(context, node->anchor.x, node->anchor.y, node->size.x, outlineColour);
			context.surface->HLine(context, node->anchor.x, node->anchor.y + node->size.y - 1, node->size.x, outlineColour);
			context.surface->VLine(context, node->anchor.x, node->anchor.y + 1, node->size.y - 2, outlineColour);
			context.surface->VLine(context, node->anchor.x + node->size.x - 1, node->anchor.y + 1, node->size.y - 2, outlineColour);

			DrawContext croppedContext = context;
			croppedContext.Restrict(node->anchor.x, node->anchor.y, node->anchor.x + node->size.x, node->anchor.y + decoder->GetLinesDecoded());
			croppedContext.surface->BlitImage(croppedContext, &data->image, node->anchor.x, node->anchor.y);
			drewProgressiveImage = true;
		}
	}

	if (!(data->state == ImageNode::FinishedDownloadingContent && data->image.lines.IsAllocated())
		&& !drewProgressiveImage)
	{
		Image* image = data->state == ImageNode::ErrorDownloading ? Assets.brokenImageIcon : Assets.imageIcon;

		if (data->IsBrokenImageWithoutDimensions())
		{
			context.surface->BlitImage(context, image, node->anchor.x, node->anchor.y);
		}
		else
		{
			context.surface->HLine(context, node->anchor.x, node->anchor.y, node->size.x, outlineColour);
			context.surface->HLine(context, node->anchor.x, node->anchor.y + node->size.y - 1, node->size.x, outlineColour);
			context.surface->VLine(context, node->anchor.x, node->anchor.y + 1, node->size.y - 2, outlineColour);
			context.surface->VLine(context, node->anchor.x + node->size.x - 1, node->anchor.y + 1, node->size.y - 2, outlineColour);

			DrawContext croppedContext = context;
			croppedContext.Restrict(node->anchor.x + 1, node->anchor.y + 1, node->anchor.x + node->size.x - 1, node->anchor.y + node->size.y - 1);
			croppedContext.surface->BlitImage(croppedContext, image, node->anchor.x + 2, node->anchor.y + 2);

			if (data->HasAltText())
			{
				char* altText = data->GetAltText();
				Font* font = node->GetStyleFont();
				uint8_t textColour = App::Get().page.colourScheme.textColour;
				croppedContext.surface->DrawString(croppedContext, font, altText, node->anchor.x + image->width + 4, node->anchor.y + 2, textColour, node->GetStyle().fontStyle);
			}
		}
	}

	Node* focusedNode = App::Get().ui.GetFocusedNode();
	if (focusedNode && node->IsChildOf(focusedNode))
	{
		context.surface->InvertRect(context, node->anchor.x, node->anchor.y, node->size.x, node->size.y);
	}
}

bool ImageNode::Data::IsBrokenImageWithoutDimensions()
{
	return state == ImageNode::ErrorDownloading && image.width == Assets.brokenImageIcon->width && image.height == Assets.brokenImageIcon->height;
}


ImageNode::Data* ImageNode::Construct(Allocator& allocator)
{
	return allocator.Alloc<ImageNode::Data>();
}

bool ImageNode::ShouldLoadDimensionsWhenImagesDisabled(Node* node)
{
	return false;
}

void ImageNode::BeginLayoutContext(Layout& layout, Node* node)
{
	ImageNode::Data* data = static_cast<ImageNode::Data*>(node);

	if (!data->AreDimensionsLocked())
	{
		if (data->explicitWidth.IsSet())
		{
			data->image.width = layout.CalculateWidth(data->explicitWidth);
			if (data->image.width <= 0)
				data->image.width = 1;
		}
		if(data->explicitHeight.IsSet())
		{
			data->image.height = layout.CalculateHeight(data->explicitHeight);
			if (data->image.height <= 0)
				data->image.height = 1;
		}
	}
}

void ImageNode::GenerateLayout(Layout& layout, Node* node)
{
	ImageNode::Data* data = static_cast<ImageNode::Data*>(node);

	if (!data->AreDimensionsLocked() && RESCALE_TO_FIT_SCREEN_WIDTH)
	{
		if (data->image.width > layout.MaxAvailableWidth())
		{
			int imageWidth = data->image.width;
			data->image.width = layout.MaxAvailableWidth();
			data->image.height = (uint16_t)(((long)data->image.height * data->image.width) / imageWidth);
		}
	}

	node->size.x = data->image.width;
	node->size.y = data->image.height;
	if (!data->HasDimensions() && data->HasSource())
	{
		// Keep an unsized image pickable without overriding its intrinsic size.
		node->size.x = Assets.imageIcon->width + 4;
		node->size.y = Assets.imageIcon->height + 4;
	}

	if (layout.AvailableWidth() < node->size.x)
	{
		layout.BreakNewLine();
	}

	node->anchor = layout.GetCursor(node->size.y);

	layout.ProgressCursor(node, node->size.x, node->size.y);
}

void ImageNode::LoadContent(Node* node, LoadTask& loadTask)
{
	ImageNode::Data* data = static_cast<ImageNode::Data*>(node);
	if (data && data->state != ImageNode::ErrorDownloading && data->state != ImageNode::FinishedDownloadingContent) 
	{
		const char* source = data->GetSource();

		bool manual = App::Get().IsShowingImage(node);
		if (!manual && !App::config.loadImages)
			return;

		if (!manual && !App::config.loadJpeg && IsJpegSource(source))
		{
			ImageLoadError(node);
			return;
		}

		if (!manual && TryReuseImageContent(node))
		{
			return;
		}

		source = data->GetSource();

		if (data->HasDimensions() && !App::Get().page.layout.IsFinished())
		{
			return;
		}

		if (!source)
		{
			ImageLoadError(node);
		}
		else 
		{
			bool loadDimensionsOnly = !data->HasDimensions();
			if (!loadDimensionsOnly && App::Get().pageLoadTask.HasContent())
				return;

			loadTask.Load(HTTPRequest::Get, URL::GenerateFromRelative(App::Get().page.pageURL.url, source).url,
				NULL, loadDimensionsOnly ? HTTP_CONTENT_RESPONSE_TIMEOUT_SECONDS : HTTP_RESPONSE_TIMEOUT_SECONDS);
			data->state = ImageNode::DeterminingFormat;
		}
	}
}

void ImageNode::FinishContent(Node* node, struct LoadTask& loadTask) 
{
	ImageNode::Data* data = static_cast<ImageNode::Data*>(node);

	if (data)
	{
		switch (data->state)
		{
		case ImageNode::DownloadingDimensions:
		case ImageNode::DownloadingContent:
		case ImageNode::DeterminingFormat:
			ImageLoadError(node);
			break;
		}
	}
}

void ImageNode::ImageLoadError(Node* node)
{
	ImageNode::Data* data = static_cast<ImageNode::Data*>(node);

	if (data->state != ImageNode::ErrorDownloading)
	{
		if (!data->HasDimensions())
		{
			data->image.width = Assets.brokenImageIcon->width;
			data->image.height = Assets.brokenImageIcon->height;

			if (data->HasAltText() && !App::Get().IsShowingImage(node))
			{
				Node* altTextNode = nullptr;
				if (CopyStringToScratch(imageAltTextScratch,
					sizeof(imageAltTextScratch),
					data->GetAltText()))
				{
					altTextNode = TextElement::Construct(MemoryManager::pageAllocator, imageAltTextScratch);
				}
				if (altTextNode)
				{
					node->InsertSibling(altTextNode);
					data->hasAltSibling = true;
					altTextNode->Handler().ApplyStyle(altTextNode);
				}
			}
		}
		data->state = ImageNode::ErrorDownloading;
	}
}


bool ImageNode::ParseContent(Node* node, char* buffer, size_t count)
{
	ImageNode::Data* data = static_cast<ImageNode::Data*>(node);

	if (data->state == ImageNode::DeterminingFormat)
	{
		bool loadDimensionsOnly = !data->HasDimensions();
		LoadTask& loadTask = App::Get().pageContentLoadTask;
		
		if (!App::config.loadImages && !App::Get().IsShowingImage(node) && !loadDimensionsOnly)
		{
			data->state = ImageNode::DownloadingDimensions;
			FinishImageLoadSuccess(node);
			return false;
		}
		else if(loadDimensionsOnly && IsJpegLoad(data, loadTask))
		{
			ResetJpegDimensionScanner();
			data->state = ImageNode::DownloadingDimensions;
			lastLinesDecoded = 0;
			App::Get().ui.SetStatusMessage("Reading JPEG size...", StatusBarNode::GeneralStatus);
		}
		else if(CreateDecoderForImageLoad(data, loadTask))
		{
			ImageDecoder::Get()->Begin(&data->image, loadDimensionsOnly);
			data->state = loadDimensionsOnly ? ImageNode::DownloadingDimensions : ImageNode::DownloadingContent;
			lastLinesDecoded = 0;
		}
		else
		{
			// Unsupported image format
			ImageLoadError(node);
			return false;
		}
	}

	if (data->state == ImageNode::DownloadingDimensions
		&& IsJpegLoad(data, App::Get().pageContentLoadTask))
	{
		uint8_t scanState = ScanJpegDimensions(&data->image, (uint8_t*)buffer, count);
		if (scanState == JpegDimSuccess)
		{
			FinishImageLoadSuccess(node);
		}
		else if (scanState == JpegDimFailure)
		{
			ImageLoadError(node);
		}

		return scanState == JpegDimScanning;
	}

	ImageDecoder* decoder = ImageDecoder::Get();
	if (!decoder)
	{
		ImageLoadError(node);
		return false;
	}

	if (data->state == ImageNode::DownloadingContent)
	{
		LoadTask& loadTask = App::Get().pageContentLoadTask;
		bool jpegBytesFinished = loadTask.IsDownloadComplete()
			|| (loadTask.type == LoadTask::LocalFile && !loadTask.HasContent());
		if (jpegBytesFinished && IsJpegLoad(data, loadTask))
		{
			App::Get().ui.SetStatusMessage("Image Decode (Press ESC to cancel)", StatusBarNode::GeneralStatus);
		}
	}

	decoder->Process((uint8_t*) buffer, count);
	if (decoder->GetState() == ImageDecoder::Success)
	{
		FinishImageLoadSuccess(node);
	}
	else if (decoder->GetState() == ImageDecoder::Cancelled)
	{
		App::Get().ui.SetStatusMessage("Image decode cancelled", StatusBarNode::GeneralStatus);
		ImageLoadError(node);
	}
	else if (decoder->GetState() == ImageDecoder::Decoding)
	{
		int linesDecoded = decoder->GetLinesDecoded();
		if (linesDecoded - lastLinesDecoded >= IMAGE_PROGRESSIVE_REDRAW_LINES)
		{
			App::Get().pageRenderer.MarkNodeDirty(node, lastLinesDecoded, linesDecoded);
			lastLinesDecoded = linesDecoded;
		}
	}
	else
	{
		ImageLoadError(node);
	}

	return decoder->GetState() == ImageDecoder::Decoding;
}
