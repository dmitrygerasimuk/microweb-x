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

#include <i86.h>
#include <stdarg.h>
#include "../Platform.h"
#ifndef HP95LX
#include "Hercules.h"
#endif
#include "../VidModes.h"
#include "BIOSVid.h"
#include "DOSInput.h"
#include "DOSNet.h"

#include "../Image/Image.h"
#include "../Cursor.h"
#include "../Font.h"
#include "../Draw/Surface.h"
#include "../Memory/Memory.h"
#include "../Memory/MemoryLog.h"
#include "../App.h"

VideoDriver* Platform::video = nullptr;
InputDriver* Platform::input = nullptr;
NetworkDriver* Platform::network = nullptr;

static bool platformExitCleanupRegistered = false;
static bool platformShutdownStarted = false;

static void ShutdownDOSPlatformDevices()
{
	if (platformShutdownStarted)
	{
		return;
	}
	platformShutdownStarted = true;

	MemoryDebugLog("BOOT dos platform cleanup begin");
	if (Platform::network)
	{
		MemoryDebugLog("BOOT net shutdown begin");
		Platform::network->Shutdown();
		MemoryDebugLog("BOOT net shutdown done");
	}
	if (Platform::input)
	{
		MemoryDebugLog("BOOT input shutdown begin");
		Platform::input->Shutdown();
		MemoryDebugLog("BOOT input shutdown done");
	}
	MemoryManager::pageBlockAllocator.Shutdown();
	if (Platform::video)
	{
		MemoryDebugLog("BOOT video shutdown begin");
		Platform::video->Shutdown();
		MemoryDebugLog("BOOT video shutdown done");
	}
	delete Platform::video;
	Platform::video = nullptr;
	Platform::input = nullptr;
	Platform::network = nullptr;
	MemoryDebugLog("BOOT dos platform cleanup done");
}

static void PlatformExitCleanup()
{
	ShutdownDOSPlatformDevices();
}

/*
	Find6845
	
	This routine detects the presence of the CRTC on a MDA, CGA or HGC.
	The technique is to write and read register 0Fh of the chip (cursor
	low). If the same value is read as written, assume the chip is
	present at the specified port addr.
*/
bool Find6845(int port);
#pragma aux Find6845 = \
	"mov al, 0xF" \
	"out dx, al" \
	"inc dx" \
	"in al, dx" \
	"mov ah, al" \
	"mov al, 0x66" \
	"out dx, al" \
	"mov cx, 0x100" \
	"W1:" \
	"loop W1" \
	"in al, dx" \
	"xchg ah, al" \
	"out dx, al" \
	"mov al, 1" \
	"cmp ah, 0x66" \
	"je found" \
	"mov al, 0" \
	"found:" \
	parm [dx] \
	modify [ax dx cx] \
	value [al]

/*
	Distinguishes between an MDA
	and a Hercules adapter by monitoring bit 7 of the CRT Status byte.
	This bit changes on Hercules adapters but does not change on an MDA.
*/
bool DetectHercules();
#pragma aux DetectHercules = \
	"mov dl, 0xba" \
	"in al, dx" \
	"and al, 0x80" \
	"mov ah, al" \
	"mov cx, 0x8000" \
	"L1:" \
	"in al, dx" \
	"and al, 0x80" \
	"cmp ah, al" \
	"loope L1" \
	"mov al, 1" \
	"jne found" \
	"mov al, 0" \
	"found:" \
	modify [ax cx dx] \
	value [al]

/* 
	On an Amstrad PC1512 this returns the ROS version in AX (BH = Release, BL = Issue)
	returns 0 if not an Amstrad PC1512
 */
unsigned int GetAmstradROSVersion(void);

#pragma aux GetAmstradROSVersion = \
    "clc"            /* Clear carry flag */ \
    "xor bx, bx"     /* Set BX to 0 */      \
    "mov ah, 6"      /* Enhanced Sub-Function 6 */      \
    "int 15h"        /* Call Enhanced Function IRQ */   \
    "jnc done"		 /* If Carry is clear, return version in BX */  \
    "xor bx, bx"     /* Carry set: not an Amstrad, clear BX to zero */    \
    "done:"                                             \
    value [bx]                                          \
    modify [ax bx];

static const int HP95LXMode = 13;
static const int Hercules = 10;
static const int CGA = 0;
static const int CGAPalmtop = 1;
static const int EGA200 = 4;
static const int EGA = 6;
static const int VGA = 8;
static const int Amstrad = 14;

static int AutoDetectVideoMode()
{
	union REGS inreg, outreg;

	// Look for HP 95LX
	inreg.x.ax = 0x4dd4;
	int86(0x15, &inreg, &outreg);
	if (outreg.x.bx == 0x4850)
	{
		if (outreg.x.cx == 0x0101)
		{
			return HP95LXMode;
		}
		else if (outreg.x.cx == 0x0102)
		{
			return CGAPalmtop;
		}
	}

	// First try detect presence of VGA card
	inreg.x.ax = 0x1200;		
	inreg.h.bl = 0x32;
	int86(0x10, &inreg, &outreg);
	if (outreg.h.al == 0x12)
	{
		return VGA;
	}

	// Attempt to detect EGA card
	inreg.x.ax = 0x1200;
	inreg.h.bl = 0x10;
	int86(0x10, &inreg, &outreg);

	if (outreg.h.bl < 4)
	{
		if (outreg.h.bl == 0)
		{
			return EGA200;
		}
		return EGA;
	}

	// Check if an Amstrad PC1512
	if (GetAmstradROSVersion() != 0)
	{
		return Amstrad;
	}

	// Attempt to detect CGA
	// Note we are preferring CGA over Hercules because some CGA devices are errorneously reporting Hercules support
	if (Find6845(0x3d4))
	{
		return CGA;
	}

	bool isMono = Find6845(0x3b4);
	
	// Attempt to detect Hercules
	if (isMono && DetectHercules())
	{
		return Hercules;
	}

	return CGA;
}

#include "../Node.h"
#include <stdio.h>
#include <ctype.h>
#include <string.h>


static bool HasCommandLineArg(int argc, char* argv[], const char* arg)
{
	for (int n = 1; n < argc; n++)
	{
		if (!stricmp(argv[n], arg))
		{
			return true;
		}
	}
	return false;
}

static void InitDOSNetwork(int argc, char* argv[])
{
	if (HasCommandLineArg(argc, argv, "-nonet"))
	{
		MemoryDebugLog("BOOT net skipped by -nonet");
		Platform::network = new NetworkDriver();
	}
	else
	{
		MemoryDebugLog("BOOT net alloc begin");
		DOSNetworkDriver* dosNetwork = new DOSNetworkDriver();
		if (dosNetwork && HasCommandLineArg(argc, argv, "-netlegacy"))
		{
			MemoryDebugLog("BOOT net legacy pump enabled");
			dosNetwork->SetLegacyPump(true);
		}
#ifdef HP95LX
		if (dosNetwork)
		{
			MemoryDebugLog("BOOT hp95lx conservative dns enabled");
			dosNetwork->SetConservativeDns(true);
		}
#else
		if (dosNetwork && (HasCommandLineArg(argc, argv, "-dnssafe") || HasCommandLineArg(argc, argv, "-dnsconservative")))
		{
			MemoryDebugLog("BOOT net conservative dns enabled");
			dosNetwork->SetConservativeDns(true);
		}
#endif
		Platform::network = dosNetwork;
		if (Platform::network)
		{
			MemoryDebugLog("BOOT net init begin");
			Platform::network->Init();
			MemoryDebugLog("BOOT net init done connected=%d", Platform::network->IsConnected());
		}
		else Platform::FatalError("Could not create network driver");
	}
}

bool Platform::Init(int argc, char* argv[])
{
	MemoryDebugLog("BOOT dos platform init begin");
	if (!platformExitCleanupRegistered)
	{
		atexit(PlatformExitCleanup);
		platformExitCleanupRegistered = true;
	}
#ifndef HP95LX
	InitDOSNetwork(argc, argv);
#endif

	VideoModeInfo* videoMode = nullptr;

	// Check for video mode argument
	for (int n = 1; n < argc; n++)
	{
		if (strstr(argv[n], "-video=") == argv[n])
		{
			int chosenMode = tolower(argv[n][7]) - 'a';
			if (chosenMode >= 0 && chosenMode < GetNumVideoModes())
			{
				videoMode = &VideoModeList[chosenMode];
			}
			break;
		}
	}

	if (!videoMode)
	{
#ifdef HP95LX
		videoMode = &VideoModeList[HP95LXMode];
		MemoryDebugLog("BOOT hp95lx forced video mode");
#else
		MemoryDebugLog("BOOT video picker begin");
		int suggestedMode = AutoDetectVideoMode();
		MemoryDebugLog("BOOT video autodetect suggested=%d", suggestedMode);
		videoMode = ShowVideoModePicker(suggestedMode);
		MemoryDebugLog("BOOT video picker done mode=%p", videoMode);
#endif
	}

	if (!videoMode)
	{
		MemoryDebugLog("BOOT video picker cancelled");
		return false;
	}

	if (videoMode == &VideoModeList[HP95LXMode] || videoMode == &VideoModeList[CGAPalmtop])
	{
		App::config.invertScreen = true;
	}

	MemoryDebugLog("BOOT video driver alloc begin bios=%u", (unsigned)videoMode->biosVideoMode);
#ifndef HP95LX
	if (videoMode->biosVideoMode == HERCULES_MODE)
	{
		video = new HerculesDriver();
	}
	else
#endif
	{
		video = new BIOSVideoDriver();
	}

	if (!video)
	{
		FatalError("Could not create video driver");
	}

	MemoryDebugLog("BOOT video init begin");
	video->Init(videoMode);
	MemoryDebugLog("BOOT video init done %dx%d", video->screenWidth, video->screenHeight);
	DOSInputDriver* dosInput = new DOSInputDriver();
	if (dosInput && HasCommandLineArg(argc, argv, "-nomouse"))
	{
		dosInput->DisableMouse();
	}
	if (dosInput && (HasCommandLineArg(argc, argv, "-mousesafe") || HasCommandLineArg(argc, argv, "-nomousereset")))
	{
		dosInput->DisableMouseReset();
	}
	input = dosInput;
	if (input)
	{
		MemoryDebugLog("BOOT input init begin");
		input->Init();
		MemoryDebugLog("BOOT input init done");
	}
	else FatalError("Could not create input driver");

#ifdef HP95LX
	InitDOSNetwork(argc, argv);
#endif

	MemoryDebugLog("BOOT dos platform init done");
	return true;
}

void Platform::Shutdown()
{
	MemoryDebugLog("BOOT dos platform shutdown begin");
	ShutdownDOSPlatformDevices();
	MemoryDebugLog("BOOT dos platform shutdown done");
}

void Platform::Update()
{
	if (network)
	{
		network->Update();
	}
	if (input)
	{
		input->Update();
	}
}

void Platform::FatalError(const char* message, ...)
{
	MemoryDebugLog("BOOT fatal begin");
	va_list args;

	ShutdownDOSPlatformDevices();

	va_start(args, message);
	vfprintf(stderr, message, args);
	printf("\n");
	va_end(args);

	MemoryDebugLog("BOOT fatal exit");
	exit(1);
}
