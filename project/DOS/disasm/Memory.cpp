#include <string.h>
#include <malloc.h>
#include <stdio.h>

#include "Memory.h"
#include "MemoryLog.h"

#ifdef MW_DEBUG_MEMORY_LOG
#include <stdarg.h>
#endif

#ifdef _DOS
#include <dos.h>
#include "../DOS/EMS.h"
#include "../DOS/XMS.h"

extern EMSManager ems;
extern XMSManager xms;

unsigned int GetMemFreeKB(void);

#pragma aux GetMemFreeKB = \
    "mov ah, 48h"    /* DOS: Allocate Memory Block */ \
    "mov bx, 0FFFFh" /* Request impossible amount */ \
    "int 21h"        /* Call DOS; BX returns max paragraphs */ \
    "mov ax, bx"     /* Move paragraphs to AX */ \
    "mov cl, 6"      /* Prepare to shift by 6 bits */ \
    "shr ax, cl"     /* AX = AX / 64 (converts paragraphs to KB) */ \
    value [ax]       \
    modify [ax bx cl];

#endif

LinearAllocator MemoryManager::pageAllocator;
MallocWrapper MemoryManager::interfaceAllocator;
MemBlockAllocator MemoryManager::pageBlockAllocator;


#ifdef MW_DEBUG_MEMORY_LOG

static bool memoryDebugLogEnabled = false;

void MemoryDebugLogSetEnabled(bool enabled)
{
    bool wasEnabled = memoryDebugLogEnabled;
    memoryDebugLogEnabled = enabled;

    if (enabled && !wasEnabled)
    {
        FILE* file = fopen("C:\\MEMLOG.TXT", "w");
        if (!file)
        {
            file = fopen("MEMLOG.TXT", "w");
        }
        if (file)
        {
            fprintf(file, "MEMLOG enabled\n");
            fclose(file);
        }
    }
}

void MemoryDebugLogEnableFromArgs(int argc, char* argv[])
{
    int n;

    for (n = 1; n < argc; n++)
    {
        if (!stricmp(argv[n], "-debug") ||
            !stricmp(argv[n], "-debugmem") ||
            !stricmp(argv[n], "-memlog") ||
            !stricmp(argv[n], "-bootlog"))
        {
            MemoryDebugLogSetEnabled(true);
            MemoryDebugLog("BOOT memlog early-enabled arg=%s", argv[n]);
            return;
        }
    }
}

bool MemoryDebugLogIsEnabled()
{
    return memoryDebugLogEnabled;
}

void MemoryDebugLog(const char* fmt, ...)
{
    FILE* file;
    va_list ap;

    if (!memoryDebugLogEnabled)
    {
        return;
    }

    file = fopen("C:\\MEMLOG.TXT", "a");
    if (!file)
    {
        file = fopen("MEMLOG.TXT", "a");
    }
    if (!file)
    {
        return;
    }

    va_start(ap, fmt);
    vfprintf(file, fmt, ap);
    va_end(ap);

    fprintf(file, "\n");
    fclose(file);
}

#endif


void MemoryManager::GenerateMemoryReport(char* outString)
{
#ifdef _DOS
//  int DOSavailable = 0;
//  union REGS inreg, outreg;
//  inreg.x.ax = 0x4800;
//  inreg.x.bx = 0;
//  intdos(&inreg, &outreg);
//  DOSavailable = outreg.x.bx / 64;

    int EMSallocated = ems.TotalAllocated() / 1024;
    int EMSused = ems.TotalUsed() / 1024;
    int XMSallocated = xms.TotalAllocated() / 1024;
    int XMSused = xms.TotalUsed() / 1024;
    int DOSavailable = GetConventionalMemoryAvailableKB();
    int swapUsed = MemoryManager::pageBlockAllocator.SwapAllocated() / 1024;

    snprintf(outString, 100,
        "Conv: %d/%dK DOS free: %dK EMS: %d/%dK XMS: %d/%dK Block: %dK Swap: %dK Err: %d\n",
        (int)(MemoryManager::pageAllocator.TotalUsed() / 1024),
        (int)(MemoryManager::pageAllocator.TotalAllocated() / 1024),
        DOSavailable,
        EMSused,
        EMSallocated,
        XMSused,
        XMSallocated,
        (int)(MemoryManager::pageBlockAllocator.TotalAllocated() / 1024),
        swapUsed,
        MemoryManager::pageAllocator.GetError());
#else
    snprintf(outString, 100,
        "Conv: Alloc: %dK Used: %dK Block allocation: %dK\n",
        (int)(MemoryManager::pageAllocator.TotalAllocated() / 1024),
        (int)(MemoryManager::pageAllocator.TotalUsed() / 1024),
        (int)(MemoryManager::pageBlockAllocator.TotalAllocated() / 1024));
#endif
}


long MemoryManager::GetConventionalMemoryAvailableKB()
{
#ifdef _DOS
    return GetMemFreeKB();
#else
    // Placeholder for other platforms - 1MB free
    return 1024;
#endif
}