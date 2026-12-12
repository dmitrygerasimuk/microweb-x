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

#include <stdio.h>
#include "Platform.h"
#include "App.h"
#include "Memory/MemoryLog.h"
#include "Version.h"

const char g_buildInfo[] =
    "MWX_BUILD|"
    "version=" APP_VERSION
    "|branch=" GIT_BRANCH
    "|commit=" GIT_COMMIT
#if GIT_DIRTY < 0
    "|dirty=unknown"
#elif GIT_DIRTY
    "|dirty=1"
#else
    "|dirty=0"
#endif
    "|build_date=" __DATE__
    "|build_time=" __TIME__;


#pragma warning(disable:4996)

int main(int argc, char* argv[])
{
	 
printf( "MicroWeb-X %s %s (%s) %s %s\n",
    APP_VERSION,
    GIT_BRANCH,
    GIT_COMMIT,
    __DATE__,
    __TIME__);


	MemoryDebugLogEnableFromArgs(argc, argv);
	MemoryDebugLog("BOOT main begin argc=%d", argc);
	MemoryDebugLog("BOOT build info: %s", g_buildInfo);
	MemoryDebugLog("BOOT platform init begin");
	if (!Platform::Init(argc, argv))
	{
		MemoryDebugLog("BOOT platform init cancelled");
		return 0;
	}
	MemoryDebugLog("BOOT platform init done");

	App* app = new App();

	if (!app)
	{
		MemoryDebugLog("BOOT app alloc failed");
		Platform::FatalError("Error allocating memory for application");
		return 0;
	}

	MemoryDebugLog("BOOT app run begin");
	app->Run(argc, argv);
	MemoryDebugLog("BOOT app run done");

	MemoryDebugLog("BOOT platform shutdown begin");
	Platform::Shutdown();
	MemoryDebugLog("BOOT platform shutdown done");

	return 0;
}
