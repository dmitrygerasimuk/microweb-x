#include "Screenshot.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void WriteU16(FILE* f, unsigned int value)
{
	fputc(value & 0xff, f);
	fputc((value >> 8) & 0xff, f);
}

static void WriteU32(FILE* f, unsigned long value)
{
	fputc((int)(value & 0xff), f);
	fputc((int)((value >> 8) & 0xff), f);
	fputc((int)((value >> 16) & 0xff), f);
	fputc((int)((value >> 24) & 0xff), f);
}

static void WriteRGBQuad(FILE* f, unsigned char r, unsigned char g, unsigned char b)
{
	/* BMP palette order is B, G, R, reserved */
	fputc(b, f);
	fputc(g, f);
	fputc(r, f);
	fputc(0, f);
}

static void WriteDefaultVGAPalette(FILE* f)
{
	static const unsigned char ega16[16][3] =
	{
		{   0,   0,   0 }, /* 0  black */
		{   0,   0, 170 }, /* 1  blue */
		{   0, 170,   0 }, /* 2  green */
		{   0, 170, 170 }, /* 3  cyan */
		{ 170,   0,   0 }, /* 4  red */
		{ 170,   0, 170 }, /* 5  magenta */
		{ 170,  85,   0 }, /* 6  brown */
		{ 170, 170, 170 }, /* 7  light gray */
		{  85,  85,  85 }, /* 8  dark gray */
		{  85,  85, 255 }, /* 9  bright blue */
		{  85, 255,  85 }, /* 10 bright green */
		{  85, 255, 255 }, /* 11 bright cyan */
		{ 255,  85,  85 }, /* 12 bright red */
		{ 255,  85, 255 }, /* 13 bright magenta */
		{ 255, 255,  85 }, /* 14 yellow */
		{ 255, 255, 255 }  /* 15 white */
	};

	int i;

	/*
		First 16 colours are DOS/EGA-like.
		The rest are a simple grayscale ramp.

		This is intentionally generic. Later, if Microweb-X has a real
		current palette table, this function can be replaced with one that
		writes the actual active palette.
	*/
	for (i = 0; i < 16; i++)
	{
		WriteRGBQuad(f, ega16[i][0], ega16[i][1], ega16[i][2]);
	}

	for (i = 16; i < 256; i++)
	{
		unsigned char v = (unsigned char)i;
		WriteRGBQuad(f, v, v, v);
	}
}

static bool FileExists(const char* filename)
{
	FILE* f = fopen(filename, "rb");

	if (f)
	{
		fclose(f);
		return true;
	}

	return false;
}

static bool MakeNextScreenshotFilename(char* out, int outSize)
{
	int i;

	if (!out || outSize < 13)
		return false;

	for (i = 1; i <= 999999; i++)
	{
		sprintf(out, "MW%06d.BMP", i);

		if (!FileExists(out))
			return true;
	}

	return false;
}


static bool WriteSurfacePalette(FILE* f, DrawSurface* surface)
{
	uint8_t palette[256 * 3];

	if (!surface || !surface->ReadPalette(palette, 256))
	{
		return false;
	}

	for (int i = 0; i < 256; i++)
	{
		WriteRGBQuad(
			f,
			palette[i * 3 + 0],
			palette[i * 3 + 1],
			palette[i * 3 + 2]
		);
	}

	return true;
}

bool SaveScreenshotBMP(DrawSurface* surface, const char* filename)
{
	FILE* f;
	unsigned char* line;
	unsigned char padding[4];
	unsigned long rowSize;
	unsigned long pixelDataSize;
	unsigned long paletteSize;
	unsigned long headerSize;
	unsigned long fileSize;
	int pad;
	int y;

	if (!surface || !filename)
		return false;

	if (surface->width <= 0 || surface->height <= 0)
		return false;

	f = fopen(filename, "wb");
	if (!f)
		return false;

	line = (unsigned char*)malloc(surface->width);
	if (!line)
	{
		fclose(f);
		return false;
	}

	memset(padding, 0, sizeof(padding));

	/*
		8-bit BMP rows are padded to 4-byte boundary.
		We save every surface as 8-bit indexed, one byte per pixel.
	*/
	rowSize = (unsigned long)((surface->width + 3) & ~3);
	pad = (int)(rowSize - (unsigned long)surface->width);

	pixelDataSize = rowSize * (unsigned long)surface->height;
	paletteSize = 256UL * 4UL;
	headerSize = 14UL + 40UL + paletteSize;
	fileSize = headerSize + pixelDataSize;

	/* BITMAPFILEHEADER */
	fputc('B', f);
	fputc('M', f);
	WriteU32(f, fileSize);
	WriteU16(f, 0);
	WriteU16(f, 0);
	WriteU32(f, headerSize);

	/* BITMAPINFOHEADER */
	WriteU32(f, 40UL);                         /* biSize */
	WriteU32(f, (unsigned long)surface->width); /* biWidth */
	WriteU32(f, (unsigned long)surface->height);/* biHeight, positive = bottom-up */
	WriteU16(f, 1);                            /* biPlanes */
	WriteU16(f, 8);                            /* biBitCount */
	WriteU32(f, 0UL);                          /* biCompression = BI_RGB */
	WriteU32(f, pixelDataSize);                /* biSizeImage */
	WriteU32(f, 2835UL);                       /* biXPelsPerMeter, approx 72 DPI */
	WriteU32(f, 2835UL);                       /* biYPelsPerMeter */
	WriteU32(f, 256UL);                        /* biClrUsed */
	WriteU32(f, 0UL);                          /* biClrImportant */

	if (!WriteSurfacePalette(f, surface))
{
	WriteDefaultVGAPalette(f);
}

	/*
		BMP stores rows bottom-up.
		ReadLine contract is top-down screen coordinates.
	*/
	for (y = surface->height - 1; y >= 0; y--)
	{
		if (!surface->ReadLine(y, line))
		{
			free(line);
			fclose(f);
			return false;
		}

		if (fwrite(line, 1, surface->width, f) != (size_t)surface->width)
		{
			free(line);
			fclose(f);
			return false;
		}

		if (pad)
		{
			if (fwrite(padding, 1, pad, f) != (size_t)pad)
			{
				free(line);
				fclose(f);
				return false;
			}
		}
	}

	free(line);

	if (fclose(f) != 0)
		return false;

	return true;
}

bool SaveNextScreenshotBMP(DrawSurface* surface)
{
	char filename[13];

	if (!MakeNextScreenshotFilename(filename, sizeof(filename)))
		return false;

	return SaveScreenshotBMP(surface, filename);
}