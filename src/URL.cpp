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

#include "URL.h"

URL::URL()
{
	url[0] = '\0';
}

URL::URL(const char* inURL)
{
	strcpy(url, inURL);
}

URL::URL(const URL& other)
{
	strcpy(url, other.url);
}

URL& URL::operator= (const URL& other)
{
	strcpy(url, other.url);
	return *this;
}

URL& URL::operator= (const char* other)
{
	strcpy(url, other);
	return *this;
}

char URL::LowerURLChar(char c)
{
	return (c >= 'A' && c <= 'Z') ? c + ('a' - 'A') : c;
}

bool URL::IsAmpEscape(const char* text)
{
	const char amp[] = "amp;";

	if (text[0] != '&')
	{
		return false;
	}

	for (int n = 0; n < 4; n++)
	{
		if (!text[n + 1] || LowerURLChar(text[n + 1]) != amp[n])
		{
			return false;
		}
	}
	return true;
}

char* URL::FindAmpEscape(char* text)
{
	for (char* ptr = text; *ptr; ptr++)
	{
		if (IsAmpEscape(ptr))
		{
			return ptr;
		}
	}
	return NULL;
}

void URL::EscapeRequestWhitespace()
{
	char* ptr = url;
	while (ptr = strchr(ptr, ' '))
	{
		if (strlen(url) + 2 >= MAX_URL_LENGTH)
		{
			*ptr = '\0';
			return;
		}

		memmove(ptr + 3, ptr + 1, strlen(ptr + 1) + 1);
		*ptr++ = '%';
		*ptr++ = '2';
		*ptr++ = '0';
	}
}

void URL::CleanUp()
{
	// Replace back slashes with forward ones
	for (char* ptr = url; *ptr; ptr++)
	{
		if (*ptr == '\\')
			*ptr = '/';
	}

	// Collapse /./ and /../
	char* directory;
	while (directory = strstr(url, "/./"))
	{
		strcpy(directory, directory + 2);
	}
	directory = strstr(url, "/../");
	char* protocolEnd = strstr(url, "://");
	if (protocolEnd)
		protocolEnd += 3;

	while (directory && directory > url)
	{
		char* prevSlash = directory - 1;
		while (prevSlash > url && *prevSlash != '/' && prevSlash > protocolEnd)
		{
			prevSlash--;
		}
		if (*prevSlash == '/' && prevSlash > url)
		{
			strcpy(prevSlash, directory + 3);
			directory = strstr(prevSlash, "/../");
		}
		else
		{
			// At most top level, collapse remaining /../ instances
			while (directory)
			{
				strcpy(directory, directory + 3);
				directory = strstr(url, "/../");
			}
			break;
		}
	}

	// Fix &amp escape sequences
	char* match;
	while (match = FindAmpEscape(url))
	{
		memmove(match + 1, match + 5, strlen(match + 5) + 1);
	}

	EscapeRequestWhitespace();
}

void URL::GenerateFromRelative(URL& result, const char* baseURL, const char* relativeURL)
{
	// First check if the relative URL is actually an absolute URL
	const char* protocolLocation = strstr(relativeURL, "://");
	if (protocolLocation)
	{
		const char* questionMarkLocation = strchr(relativeURL, '?');

		if (!questionMarkLocation || protocolLocation < questionMarkLocation)
		{
			result = relativeURL;
			result.CleanUp();
			return;
		}
	}

	// Starting with // should be treated as an absolte URL but we will prepend with http://
	if (strstr(relativeURL, "//") == relativeURL)
	{
		strcpy(result.url, "http:");
		strcpy(result.url + 5, relativeURL);
		result.CleanUp();
		return;
	}

	// Check if this is a hash link
	if (relativeURL[0] == '#')
	{
		strcpy(result.url, baseURL);

		// Strip any existing hash link
		char* existing = strchr(result.url, '#');
		if (existing)
		{
			*existing = '\0';
		}

		strcpy(result.url + strlen(result.url), relativeURL);
		result.CleanUp();
		return;
	}

	// find last '/' in base
	const char* baseQuestionMarkLocation = strchr(baseURL, '?');
	const char* lastSlashPos = NULL;

	if (baseQuestionMarkLocation)
	{
		lastSlashPos = strchr(baseURL, '/');

		while (lastSlashPos)
		{
			const char* slashPos = strchr(lastSlashPos + 1, '/');
			if (!slashPos)
			{
				break;
			}
			else if (slashPos < baseQuestionMarkLocation)
			{
				lastSlashPos = slashPos;
			}
			else break;
		}
	}
	else
	{
		const char* baseProtocolLocation = strstr(baseURL, "://");
		if (baseProtocolLocation)
		{
			lastSlashPos = strrchr(baseProtocolLocation + 3, '/');
		}
		else
		{
			lastSlashPos = strrchr(baseURL, '/');
		}
		if (!lastSlashPos)
		{
			lastSlashPos = baseURL + strlen(baseURL);
		}
	}

	// Skip leading '/' on relative URL
	if (*relativeURL == '/')
	{
		while (*relativeURL == '/')
		{
			relativeURL++;
		}

		// Move lastSlashPos to the first slash position
		const char* domainPos = strstr(baseURL, "://");
		if (domainPos)
		{
			domainPos += 3;
			const char* firstSlashPos = strchr(domainPos, '/');
			if (firstSlashPos)
			{
				lastSlashPos = firstSlashPos;
			}
		}
	}

	if (lastSlashPos)
	{
		char* writePtr = result.url;

		for (const char* p = baseURL; p != lastSlashPos; p++)
		{
			*writePtr++ = *p;
		}
		*writePtr++ = '/';
		for (const char* p = relativeURL; *p; p++)
		{
			*writePtr++ = *p;
		}
		*writePtr = '\0';
	}
	else
	{
		strcpy(result.url, "http://");
		strcpy(result.url + 7, relativeURL);
	}

	result.CleanUp();
}
