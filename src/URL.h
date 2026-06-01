//
// Copyright (C) 2021 James Howard
//
// This program is free software; you can redistribute it and/or
// modify it under the terms of the GNU General Public License
// as published by the Free Software Foundation; either version 2
// of the License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU General Public License for more details.
//

#ifndef _URL_H_
#define _URL_H_

#include <string.h>
#include <stdio.h>
#pragma warning(disable:4996)

#define MAX_URL_LENGTH 512

struct URL
{
	URL();
	URL(const char* inURL);
	URL(const URL& other);
	URL& operator= (const URL& other);
	URL& operator= (const char* other);

	static char LowerURLChar(char c);
	static bool IsAmpEscape(const char* text);
	static char* FindAmpEscape(char* text);
	void EscapeRequestWhitespace();
	void CleanUp();
	static void GenerateFromRelative(URL& result, const char* baseURL, const char* relativeURL);
	static const URL& GenerateFromRelative(const char* baseURL, const char* relativeURL)
	{
		static URL result;
		GenerateFromRelative(result, baseURL, relativeURL);
		return result;
	}

	char url[MAX_URL_LENGTH];
};

#endif
