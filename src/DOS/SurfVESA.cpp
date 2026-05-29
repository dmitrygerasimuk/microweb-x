#include <memory.h>
#include <string.h>
#include <conio.h>
#include "SurfVESA.h"
#include "../Font.h"
#include "../Image/Image.h"
#include "../Memory/MemBlock.h"
#include "../Colour.h"
#include "../Platform.h"

uint16_t CurrentVESABank = 0xffff;

static inline uint16_t VESAContiguousBytes(VESAPtr p, uint16_t count)
{
	uint16_t end = (uint16_t)(p.offset + count);

	if (end < p.offset)
	{
		return (uint16_t)(0 - p.offset);
	}

	return count;
}
 

static void VESACopyToWindowWords(void* dest, const void* src, uint16_t count);

#pragma aux VESACopyToWindowWords = \
	 "push ds"           \
	"mov ds, dx"        \
	"test di, 1"        \
	"jz short copy_words" \
	"test cx, cx"       \
	"jz short copy_done" \
	"movsb"             \
	"dec cx"            \
	"jz short copy_done" \
 "copy_words:"           \
    "mov bx, cx"        \
	"shr cx, 1"         \
	"rep movsw"         \
	"test bl, 1"        \
	"jz short copy_done" \
	"movsb"             \
"copy_done:"            \
"pop ds"            \
	parm [es di] [dx si] [cx] \
	modify [ax bx cx si di];



static void VESASetWindowWords(void* dest, uint8_t value, uint16_t count);

#pragma aux VESASetWindowWords = \
	"mov ah, al"        \
	"test di, 1"        \
	"jz short set_words" \
	"test cx, cx"       \
	"jz short set_done" \
	"stosb"             \
	"dec cx"            \
	"jz short set_done" \
"set_words:"            \
	"mov bx, cx"        \
	"shr cx, 1"         \
	"rep stosw"         \
	"test bl, 1"        \
	"jz short set_done" \
	"stosb"             \
"set_done:"             \
	parm [es di] [al] [cx] \
	modify [ax bx cx di];


	static void VESACopyFromWindowWords(void far* dest, const void far* src, uint16_t count);

#pragma aux VESACopyFromWindowWords = \
	"test cx, cx"        \
	"jz short copy_done" \
	"push ds"            \
	"push es"            \
	"push es"            \
	"pop ds"             \
	"mov es, dx"         \
	"test si, 1"         \
	"jz short copy_words"\
	"movsb"              \
	"dec cx"             \
	"jz short copy_done2"\
"copy_words:"            \
	"mov bx, cx"         \
	"shr cx, 1"          \
	"rep movsw"          \
	"test bl, 1"         \
	"jz short copy_done2"\
	"movsb"              \
"copy_done2:"            \
	"pop es"             \
	"pop ds"             \
"copy_done:"             \
	parm [dx di] [es si] [cx] \
	modify [ax bx cx si di];


	static void VESAMemsetFast(VESAPtr p, uint8_t value, uint16_t count)
{
	while (count)
	{
		uint16_t n = VESAContiguousBytes(p, count);

		if (n == 0)
		{
			p.Set(value);
			++p;
			count--;
			continue;
		}

		VESASetWindowWords(p.Get(), value, n);

		p += n;
		count -= n;
	}
}


static void VESAMemcpyToFast(VESAPtr dest, const uint8_t* src, uint16_t count)
{
	while (count)
	{
		uint16_t n = VESAContiguousBytes(dest, count);

		if (n == 0)
		{
			dest.Set(*src);
			++dest;
			++src;
			count--;
			continue;
		}

		VESACopyToWindowWords(dest.Get(), src, n);

		dest += n;
		src += n;
		count -= n;
	}
}

static void VESAMemcpyFromFast(uint8_t* dest, VESAPtr src, uint16_t count)
{
	while (count)
	{
		uint16_t n = VESAContiguousBytes(src, count);

		if (n == 0)
		{
			*dest = *src.Get();
			++src;
			++dest;
			count--;
			continue;
		}

		VESACopyFromWindowWords(dest, src.Get(), n);

		src += n;
		dest += n;
		count -= n;
	}
}

static void VESAInvertFast(VESAPtr p, uint16_t count)
{
	while (count)
	{
		uint16_t n = VESAContiguousBytes(p, count);

		if (n == 0)
		{
			uint8_t* out = p.Get();
			*out ^= 0xff;
			++p;
			count--;
			continue;
		}

		uint8_t* out = p.Get();

		for (uint16_t i = 0; i < n; i++)
		{
			out[i] ^= 0xff;
		}

		p += n;
		count -= n;
	}
}

static void VESAMemcpyTransparent8Fast(VESAPtr dest, const uint8_t* src, uint16_t count)
{
	uint16_t i = 0;

	while (i < count)
	{
		while (i < count && src[i] == TRANSPARENT_COLOUR_VALUE)
		{
			i++;
		}

		uint16_t start = i;

		while (i < count && src[i] != TRANSPARENT_COLOUR_VALUE)
		{
			i++;
		}

		if (i > start)
		{
			VESAMemcpyToFast(dest + start, src + start, (uint16_t)(i - start));
		}
	}
}

DrawSurface_8BPP_VESA::DrawSurface_8BPP_VESA(int inWidth, int inHeight)
	: DrawSurface(inWidth, inHeight)
{
	lines = nullptr;
	format = DrawSurface::Format_8BPP_VESA;
	VESAlines = new VESAPtr[height];
	copyBuffer = new uint8_t[width];
	
	cursorBufferX = -1;

	uint32_t linearAddress = 0;

	for (int n = 0; n < height; n++)
	{
		VESAlines[n].linearAddress = linearAddress;
		linearAddress += width;
	}
}

void DrawSurface_8BPP_VESA::HLine(DrawContext& context, int x, int y, int count, uint8_t colour)
{
	x += context.drawOffsetX;
	y += context.drawOffsetY;

	if (y < context.clipTop || y >= context.clipBottom)
	{
		return;
	}
	if (x < context.clipLeft)
	{
		count -= (context.clipLeft - x);
		x = context.clipLeft;
	}
	if (x + count > context.clipRight)
	{
		count = context.clipRight - x;
	}
	if (count <= 0)
	{
		return;
	}

	VESAMemsetFast(VESAlines[y] + x, colour, (uint16_t)count);
}

void DrawSurface_8BPP_VESA::VLine(DrawContext& context, int x, int y, int count, uint8_t colour)
{
	x += context.drawOffsetX;
	y += context.drawOffsetY;

	if (x >= context.clipRight || x < context.clipLeft)
	{
		return;
	}
	if (y < context.clipTop)
	{
		count -= (context.clipTop - y);
		y = context.clipTop;
	}
	if (y >= context.clipBottom)
	{
		return;
	}
	if (y + count > context.clipBottom)
	{
		count = context.clipBottom - y;
	}
	if (count <= 0)
	{
		return;
	}

	VESAPtr ptr = VESAlines[y] + x;

	while (count--)
	{
		ptr.Set(colour);
		ptr += width;
	}
}

void DrawSurface_8BPP_VESA::FillRect(DrawContext& context, int x, int y, int width, int height, uint8_t colour)
{
	x += context.drawOffsetX;
	y += context.drawOffsetY;

	if (x < context.clipLeft)
	{
		width -= (context.clipLeft - x);
		x = context.clipLeft;
	}
	if (y < context.clipTop)
	{
		height -= (context.clipTop - y);
		y = context.clipTop;
	}
	if (x + width > context.clipRight)
	{
		width = context.clipRight - x;
	}
	if (y + height > context.clipBottom)
	{
		height = context.clipBottom - y;
	}
	if (width <= 0 || height <= 0)
	{
		return;
	}

	while (height)
	{
		VESAMemsetFast(VESAlines[y] + x, colour, (uint16_t)width);

		height--;
		y++;
	}
}

void DrawSurface_8BPP_VESA::DrawString(DrawContext& context, Font* font, const char* text, int x, int y, uint8_t colour, FontStyle::Type style)
{
	x += context.drawOffsetX;
	y += context.drawOffsetY;

	int startX = x;
	uint8_t lastLine = font->glyphHeight;

	if (x >= context.clipRight)
	{
		return;
	}
	if (y >= context.clipBottom)
	{
		return;
	}
	if (y + lastLine > context.clipBottom)
	{
		lastLine = (uint8_t)(context.clipBottom - y);
	}
	if (y + lastLine < context.clipTop)
	{
		return;
	}

	uint8_t firstLine = 0;
	if (y < context.clipTop)
	{
		firstLine += context.clipTop - y;
		y += firstLine;
	}

	uint8_t bold = (style & FontStyle::Bold) ? 1 : 0;
	uint8_t italic = (style & FontStyle::Italic) ? 1 : 0;

	while (*text)
	{
		unsigned char c = (unsigned char)*text++;

		if (c < 32)
		{
			continue;
		}

		int index = c - 32;
		uint8_t glyphWidth = font->glyphs[index].width;
		uint8_t glyphTop = font->glyphs[index].top;
		uint8_t glyphBottom = font->glyphs[index].bottom;
		uint8_t glyphWidthBytes = (glyphWidth + 7) >> 3;
		uint8_t* glyphData = font->glyphData + font->glyphs[index].offset;
		int outY = y;

		if (glyphBottom > lastLine - 1)
		{
			glyphBottom = lastLine - 1;
		}
		if (firstLine < glyphTop)
		{
			outY += glyphTop - firstLine;
		}
		else if (firstLine > glyphTop)
		{
			glyphData += ((firstLine - glyphTop) * glyphWidthBytes);
			glyphTop = firstLine;
		}

		if (glyphWidth == 0)
		{
			continue;
		}

		glyphWidth += bold;

		if (x + glyphWidth > context.clipRight)
		{
			break;
		}

		if (x >= 0)
		{
			for (uint8_t j = glyphTop; j <= glyphBottom; j++)
			{
				VESAPtr rowPtr = VESAlines[outY] + x;

				if (italic && j < (font->glyphHeight >> 1))
				{
					++rowPtr;
				}

				uint8_t* rowGlyphData = glyphData;
				uint16_t drawSpan = (uint16_t)(glyphWidthBytes << 3);

				if (rowPtr.offset <= 65536UL - drawSpan)
				{
					uint8_t* out = rowPtr.Get();
					uint8_t boldCarry = 0;

					for (uint8_t i = 0; i < glyphWidthBytes; i++)
					{
						uint8_t glyphPixels = *rowGlyphData++;

						if (bold)
						{
							if (boldCarry)
							{
								boldCarry = glyphPixels & 1;
								glyphPixels |= (glyphPixels >> 1) | 0x80;
							}
							else
							{
								boldCarry = glyphPixels & 1;
								glyphPixels |= (glyphPixels >> 1);
							}
						}

						if (glyphPixels & 0x80) out[0] = colour;
						if (glyphPixels & 0x40) out[1] = colour;
						if (glyphPixels & 0x20) out[2] = colour;
						if (glyphPixels & 0x10) out[3] = colour;
						if (glyphPixels & 0x08) out[4] = colour;
						if (glyphPixels & 0x04) out[5] = colour;
						if (glyphPixels & 0x02) out[6] = colour;
						if (glyphPixels & 0x01) out[7] = colour;

						out += 8;
					}
				}
				else
				{
					VESAPtr VRAMptr = rowPtr;
					uint8_t boldCarry = 0;

					for (uint8_t i = 0; i < glyphWidthBytes; i++)
					{
						uint8_t glyphPixels = *rowGlyphData++;

						if (bold)
						{
							if (boldCarry)
							{
								boldCarry = glyphPixels & 1;
								glyphPixels |= (glyphPixels >> 1) | 0x80;
							}
							else
							{
								boldCarry = glyphPixels & 1;
								glyphPixels |= (glyphPixels >> 1);
							}
						}

						for (uint8_t k = 0; k < 8; k++)
						{
							if (glyphPixels & (0x80 >> k))
							{
								VRAMptr.Set(colour);
							}
							++VRAMptr;
						}
					}
				}

				glyphData += glyphWidthBytes;
				outY++;
			}
		}

		x += glyphWidth;
	}

	if ((style & FontStyle::Underline) && y - firstLine + font->glyphHeight - 1 < context.clipBottom)
	{
		HLine(context, startX - context.drawOffsetX, y - firstLine + font->glyphHeight - 1 - context.drawOffsetY, x - startX, colour);
	}
}

void DrawSurface_8BPP_VESA::BlitImage(DrawContext& context, Image* image, int x, int y)
{
	if (!image->lines.IsAllocated())
		return;

	x += context.drawOffsetX;
	y += context.drawOffsetY;

	int srcWidth = image->width;
	int srcHeight = image->height;
	int srcPitch = image->pitch;
	int srcX = 0;
	int srcY = 0;

	int destWidth = srcWidth;
	int destHeight = srcHeight;

	if (x < context.clipLeft)
	{
		srcX += (context.clipLeft - x);
		destWidth -= (context.clipLeft - x);
		x = context.clipLeft;
	}

	if (x + destWidth > context.clipRight)
	{
		destWidth = context.clipRight - x;
	}

	if (y < context.clipTop)
	{
		srcY += (context.clipTop - y);
		destHeight -= (context.clipTop - y);
		y = context.clipTop;
	}

	if (y + destHeight > context.clipBottom)
	{
		destHeight = context.clipBottom - y;
	}

	if (destWidth <= 0 || destHeight <= 0)
	{
		return;
	}

	if (image->bpp == 8)
	{
		if (!image->hasTransparency)
		{
			for (int j = 0; j < destHeight; j++)
			{
				MemBlockHandle* imageLines = image->lines.GetDebug<MemBlockHandle*>(__FILE__, __LINE__);
				MemBlockHandle imageLine = imageLines[srcY + j];

				if (!imageLine.IsAllocated())
				{
					return;
				}

				uint8_t* src = imageLine.GetDebug<uint8_t*>(__FILE__, __LINE__) + srcX;
				VESAPtr destRow = VESAlines[y + j] + x;

				VESAMemcpyToFast(destRow, src, (uint16_t)destWidth);
			}

			return;
		}

		for (int j = 0; j < destHeight; j++)
		{
			MemBlockHandle* imageLines = image->lines.GetDebug<MemBlockHandle*>(__FILE__, __LINE__);
			MemBlockHandle imageLine = imageLines[srcY + j];

			if (!imageLine.IsAllocated())
			{
				return;
			}

			uint8_t* src = imageLine.GetDebug<uint8_t*>(__FILE__, __LINE__) + srcX;
			VESAPtr destRow = VESAlines[y + j] + x;

			VESAMemcpyTransparent8Fast(destRow, src, (uint16_t)destWidth);
		}

		return;
	}
	else if (image->bpp == 1)
	{
		for (int j = 0; j < destHeight; j++)
		{
			MemBlockHandle* imageLines = image->lines.GetDebug<MemBlockHandle*>(__FILE__, __LINE__);
			MemBlockHandle imageLine = imageLines[srcY + j];

			if (!imageLine.IsAllocated())
			{
				return;
			}

			uint8_t* src = imageLine.GetDebug<uint8_t*>(__FILE__, __LINE__) + (srcX >> 3);
			uint8_t srcMask = 0x80 >> (srcX & 7);
			VESAPtr destRow = VESAlines[y + j] + x;
			uint8_t black = 0;
			uint8_t white = 0xf;
			uint8_t buffer = *src++;

			if (destRow.offset <= 65536UL - destWidth)
			{
				uint8_t* dest = destRow.Get();

				for (int i = 0; i < destWidth; i++)
				{
					*dest++ = (buffer & srcMask) ? white : black;

					srcMask >>= 1;
					if (!srcMask)
					{
						srcMask = 0x80;
						buffer = *src++;
					}
				}
			}
			else
			{
				for (int i = 0; i < destWidth; i++)
				{
					if (buffer & srcMask)
					{
						destRow.Set(white);
					}
					else
					{
						destRow.Set(black);
					}

					++destRow;

					srcMask >>= 1;
					if (!srcMask)
					{
						srcMask = 0x80;
						buffer = *src++;
					}
				}
			}
		}
	}
}

void DrawSurface_8BPP_VESA::InvertRect(DrawContext& context, int x, int y, int width, int height)
{
	x += context.drawOffsetX;
	y += context.drawOffsetY;

	if (x < context.clipLeft)
	{
		width -= (context.clipLeft - x);
		x = context.clipLeft;
	}
	if (y < context.clipTop)
	{
		height -= (context.clipTop - y);
		y = context.clipTop;
	}
	if (x + width > context.clipRight)
	{
		width = context.clipRight - x;
	}
	if (y + height > context.clipBottom)
	{
		height = context.clipBottom - y;
	}
	if (width <= 0 || height <= 0)
	{
		return;
	}

	while (height)
	{
		VESAInvertFast(VESAlines[y] + x, (uint16_t)width);

		height--;
		y++;
	}
}

static uint8_t edge[16] =
{
	0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
};

static uint8_t widgetEdge[16] =
{
	0x0,0xf,0xf,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0xf,0xf,0x0
};

static uint8_t inner[16] =
{
	0x0,0xf,0xf,0xf,0xf,0xf,0xf,0xf,0xf,0xf,0xf,0xf,0xf,0xf,0xf,0x0
};

static uint8_t widgetInner[16] =
{
	0x0,0xf,0x0,0xf,0xf,0xf,0xf,0xf,0xf,0xf,0xf,0xf,0xf,0x0,0xf,0x0
};

static uint8_t grab[16] =
{
	0x0,0xf,0x0,0xf,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0xf,0x0,0xf,0x0
};

void DrawSurface_8BPP_VESA::DrawScrollWidgetPart(uint8_t* pixels, int x, int y)
{
	if (y < 0 || y >= height || x < 0 || x + 16 > width)
	{
		return;
	}

	VESAMemcpyToFast(VESAlines[y] + x, pixels, 16);
}

void DrawSurface_8BPP_VESA::VerticalScrollBar(DrawContext& context, int x, int y, int height, int position, int size)
{
	x += context.drawOffsetX;
	y += context.drawOffsetY;

	const int grabSize = 7;
	const int minWidgetSize = grabSize + 4;
	if (height <= 0)
	{
		return;
	}
	if (size < minWidgetSize)
	{
		size = minWidgetSize;
	}
	if (size > height)
	{
		size = height;
	}
	if (position < 0)
	{
		position = 0;
	}
	if (position > height - size)
	{
		position = height - size;
	}

	const int widgetPaddingSize = size - minWidgetSize;
	int topPaddingSize = widgetPaddingSize >> 1;
	int bottomPaddingSize = widgetPaddingSize - topPaddingSize;
	int bottomSpacing = height - position - size;

	while (position--)
	{
		DrawScrollWidgetPart(inner, x, y++);
	}

	DrawScrollWidgetPart(inner, x, y++);
	DrawScrollWidgetPart(widgetEdge, x, y++);

	while (topPaddingSize--)
	{
		DrawScrollWidgetPart(widgetInner, x, y++);
	}

	DrawScrollWidgetPart(widgetInner, x, y++);
	DrawScrollWidgetPart(grab, x, y++);
	DrawScrollWidgetPart(widgetInner, x, y++);
	DrawScrollWidgetPart(grab, x, y++);
	DrawScrollWidgetPart(widgetInner, x, y++);
	DrawScrollWidgetPart(grab, x, y++);
	DrawScrollWidgetPart(widgetInner, x, y++);

	while (bottomPaddingSize--)
	{
		DrawScrollWidgetPart(widgetInner, x, y++);
	}

	DrawScrollWidgetPart(widgetEdge, x, y++);
	DrawScrollWidgetPart(inner, x, y++);

	while (bottomSpacing--)
	{
		DrawScrollWidgetPart(inner, x, y++);
	}
}

void DrawSurface_8BPP_VESA::Clear()
{
	uint8_t colour = Platform::video->colourScheme.pageColour;

	for (int y = 0; y < height; y++)
	{
		VESAMemsetFast(VESAlines[y], colour, (uint16_t)width);
	}
}


bool DrawSurface_8BPP_VESA::ReadLine(int y, uint8_t* out)
{
	if (!out)
	{
		return false;
	}

	if (y < 0 || y >= height)
	{
		return false;
	}

	VESAMemcpyFromFast(out, VESAlines[y], (uint16_t)width);
	return true;
}

bool DrawSurface_8BPP_VESA::ReadPalette(uint8_t* outRGB, int maxColours)
{
	if (!outRGB || maxColours <= 0)
	{
		return false;
	}

	if (maxColours > 256)
	{
		maxColours = 256;
	}

	outp(0x3C7, 0);

	for (int i = 0; i < maxColours; i++)
	{
		uint8_t r6 = (uint8_t)inp(0x3C9);
		uint8_t g6 = (uint8_t)inp(0x3C9);
		uint8_t b6 = (uint8_t)inp(0x3C9);

		outRGB[i * 3 + 0] = (uint8_t)((r6 << 2) | (r6 >> 4));
		outRGB[i * 3 + 1] = (uint8_t)((g6 << 2) | (g6 >> 4));
		outRGB[i * 3 + 2] = (uint8_t)((b6 << 2) | (b6 >> 4));
	}

	for (int i = maxColours; i < 256; i++)
	{
		outRGB[i * 3 + 0] = 0;
		outRGB[i * 3 + 1] = 0;
		outRGB[i * 3 + 2] = 0;
	}

	return true;
}


void DrawSurface_8BPP_VESA::ScrollScreen(int top, int bottom, int width, int amount)
{
		
	if (amount > 0)
	{
		for (int y = top; y < bottom; y++)
		{
			VESAPtr src = VESAlines[y + amount];
			VESAPtr dest = VESAlines[y];

			VESAMemcpyFromFast(copyBuffer, src, (uint16_t)width);
			VESAMemcpyToFast(dest, copyBuffer, (uint16_t)width);
		}
	}
	else if (amount < 0)
	{
		for (int y = bottom - 1; y >= top; y--)
		{
			VESAPtr src = VESAlines[y + amount];
			VESAPtr dest = VESAlines[y];

			VESAMemcpyFromFast(copyBuffer, src, (uint16_t)width);
			VESAMemcpyToFast(dest, copyBuffer, (uint16_t)width);
		}
	}
}

void DrawSurface_8BPP_VESA::DrawCursor(struct MouseCursorData* cursor, int x, int y)
{
	HideCursor();

	x -= cursor->hotSpotX;
	y -= cursor->hotSpotY;

	{
		cursorBufferX = x;
		if (cursorBufferX < 0)
		{
			cursorBufferX = 0;
		}
		if (cursorBufferX > width - 16)
		{
			cursorBufferX = width - 16;
		}
		cursorBufferY = y;
		if (cursorBufferY < 0)
		{
			cursorBufferY = 0;
		}
		if (cursorBufferY > height - 16)
		{
			cursorBufferY = height - 16;
		}

		uint8_t* bufferPtr = cursorBuffer;
		for (int j = 0; j < 16; j++)
		{
			VESAMemcpyFromFast(bufferPtr, VESAlines[cursorBufferY + j] + cursorBufferX, 16);
			bufferPtr += 16;
		}
	}

	int cursorHeight = 16;
	uint16_t* cursorData = cursor->data;

	int shiftX = 0;
	if (x < 0)
	{
		shiftX = -x;
		x = 0;
	}

	while (cursorHeight--)
	{
		if (y >= height)
			break;

		if (y >= 0)
		{
			VESAPtr ptr = VESAlines[y] + x;

			uint16_t mask = 0x8000;
			uint16_t cursorMask = cursorData[0];
			uint16_t cursorColour = cursorData[16];
			int outX = x;
			int skipX = shiftX;

			if (ptr.offset <= 65536UL - 16)
			{
				uint8_t* out = ptr.Get();

				for (int i = 0; i < 16; i++)
				{
					if (outX >= width)
						break;

					if (skipX)
					{
						skipX--;
					}
					else
					{
						if (!(cursorMask & mask))
						{
							*out = (cursorColour & mask) ? 0xf : 0x0;
						}

						outX++;
						out++;
					}

					mask >>= 1;
				}
			}
			else
			{
				for (int i = 0; i < 16; i++)
				{
					if (outX >= width)
						break;

					if (skipX)
					{
						skipX--;
					}
					else
					{
						if (outX >= 0)
						{
							if (!(cursorMask & mask))
							{
								ptr.Set((cursorColour & mask) ? 0xf : 0x0);
							}
						}

						outX++;
						ptr++;
					}

					mask >>= 1;
				}
			}
		}

		cursorData++;
		y++;
	}
}

void DrawSurface_8BPP_VESA::HideCursor()
{
	if (cursorBufferX < 0)
	{
		return;
	}

	uint8_t* bufferPtr = cursorBuffer;
	for (int j = 0; j < 16; j++)
	{
		VESAMemcpyToFast(VESAlines[cursorBufferY + j] + cursorBufferX, bufferPtr, 16);
		bufferPtr += 16;
	}

	cursorBufferX = -1;
}
