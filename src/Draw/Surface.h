#ifndef _SURFACE_H_
#define _SURFACE_H_

#include "../Font.h"
struct Font;
struct Image;
class DrawSurface;

struct DrawContext
{
	DrawContext() {}
	DrawContext(DrawSurface* inSurface, int inClipLeft, int inClipTop, int inClipRight, int inClipBottom)
		: surface(inSurface), clipLeft(inClipLeft), clipTop(inClipTop), clipRight(inClipRight), clipBottom(inClipBottom), drawOffsetX(0), drawOffsetY(0)
	{

	}

	void Restrict(int left, int top, int right, int bottom)
	{
		left += drawOffsetX;
		right += drawOffsetX;
		top += drawOffsetY;
		bottom += drawOffsetY;
		if (left > clipLeft)
			clipLeft = left;
		if (right < clipRight)
			clipRight = right;
		if (top > clipTop)
			clipTop = top;
		if (bottom < clipBottom)
			clipBottom = bottom;
	}

	DrawSurface* surface;
	int clipLeft, clipTop, clipRight, clipBottom;
	int drawOffsetX, drawOffsetY;
};

class DrawSurface
{
public:
	enum Format
	{
		Format_1BPP,
		Format_2BPP,
		Format_8BPP,
		Format_4BPP_EGA,
		Format_4BPP_PC1512,
		Format_8BPP_VESA
	};

	DrawSurface(int inWidth, int inHeight) : width(inWidth), height(inHeight) {}
	virtual void Clear() = 0;
	virtual void HLine(DrawContext& context, int x, int y, int count, uint8_t colour) = 0;
	virtual void VLine(DrawContext& context, int x, int y, int count, uint8_t colour) = 0;
	virtual void FillRect(DrawContext& context, int x, int y, int width, int height, uint8_t colour) = 0;
	virtual void InvertRect(DrawContext& context, int x, int y, int width, int height) = 0;
	virtual void DrawString(DrawContext& context, Font* font, const char* text, int x, int y, uint8_t colour, FontStyle::Type style = FontStyle::Regular) = 0;
	virtual void BlitImage(DrawContext& context, Image* image, int x, int y) = 0;
	virtual void VerticalScrollBar(DrawContext& context, int x, int y, int height, int position, int size) = 0;
	virtual void ScrollScreen(int top, int bottom, int width, int amount) {}

	virtual void DrawCursor(struct MouseCursorData* cursor, int x, int y) {}
	virtual void HideCursor() {}
	virtual bool ReadLine(int, uint8_t*)
{
	return false;
}

virtual bool ReadPalette(uint8_t* outRGB, int maxColours)
{
	static const uint8_t ega16[16][3] =
	{
		{   0,   0,   0 },
		{   0,   0, 170 },
		{   0, 170,   0 },
		{   0, 170, 170 },
		{ 170,   0,   0 },
		{ 170,   0, 170 },
		{ 170,  85,   0 },
		{ 170, 170, 170 },
		{  85,  85,  85 },
		{  85,  85, 255 },
		{  85, 255,  85 },
		{  85, 255, 255 },
		{ 255,  85,  85 },
		{ 255,  85, 255 },
		{ 255, 255,  85 },
		{ 255, 255, 255 }
	};

	if (!outRGB || maxColours <= 0)
	{
		return false;
	}

	for (int i = 0; i < maxColours; i++)
	{
		if (i < 16)
		{
			outRGB[i * 3 + 0] = ega16[i][0];
			outRGB[i * 3 + 1] = ega16[i][1];
			outRGB[i * 3 + 2] = ega16[i][2];
		}
		else
		{
			outRGB[i * 3 + 0] = 0;
			outRGB[i * 3 + 1] = 0;
			outRGB[i * 3 + 2] = 0;
		}
	}

	return true;
}

	uint8_t** lines;
	int width, height;
	Format format;
};

#endif
