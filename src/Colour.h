#ifndef _COLOUR_H_
#define _COLOUR_H_

#include <stdint.h>

#define RGB332(red, green, blue) (((red) & 0xe0) | (((green) & 0xe0) >> 3) | (((blue) & 0xc0) >> 6))

static inline uint8_t RGBToGreyFast(uint8_t red, uint8_t green, uint8_t blue)
{
	return (uint8_t)((((uint16_t)red << 1) + ((uint16_t)green << 2) + green + blue) >> 3);
}

#define RGB_TO_GREY(red, green, blue) RGBToGreyFast((uint8_t)(red), (uint8_t)(green), (uint8_t)(blue))

#define RGB666(red, green, blue) ( ( ( (red) * 5) / 255) * 36) + ( ( ( (green) * 5) / 255) * 6) + ( ( ( (blue) * 5) / 255) ) + 16

#define TRANSPARENT_COLOUR_VALUE 0xff

struct ColourScheme
{
	uint8_t pageColour;
	uint8_t textColour;
	uint8_t linkColour;
	uint8_t buttonColour;
};

struct NamedColour
{
	const char* name;
	uint8_t colour;
};

extern ColourScheme monochromeColourScheme;
extern ColourScheme egaColourScheme;
extern ColourScheme cgaColourScheme;
extern ColourScheme compositeCgaColourScheme;
extern ColourScheme colourScheme666;

extern uint8_t cgaPaletteLUT[];
extern uint8_t egaPaletteLUT[];
extern uint8_t compositeCgaPaletteLUT[];

#endif