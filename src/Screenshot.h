#ifndef _SCREENSHOT_H_
#define _SCREENSHOT_H_

#include "Draw/Surface.h"

bool SaveScreenshotBMP(DrawSurface* surface, const char* filename);
bool SaveNextScreenshotBMP(DrawSurface* surface);

#endif