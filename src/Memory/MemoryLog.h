#ifndef _MEMORY_LOG_H_
#define _MEMORY_LOG_H_

#ifdef MW_DEBUG_MEMORY_LOG

void MemoryDebugLog(const char* fmt, ...);
void MemoryDebugLogSetEnabled(bool enabled);
void MemoryDebugLogEnableFromArgs(int argc, char* argv[]);
bool MemoryDebugLogIsEnabled();

#else

/*
    Open Watcom 1.9 friendly release mode.

    MemoryDebugLog("x=%d", x);

    becomes:

    if (1) {} else MemoryDebugLog("x=%d", x);

    Optimizer should remove the unreachable else branch.
*/
void MemoryDebugLog(const char* fmt, ...);

#define MemoryDebugLog if (1) {} else MemoryDebugLog

#define MemoryDebugLogSetEnabled(enabled)        ((void)0)
#define MemoryDebugLogEnableFromArgs(argc, argv) ((void)0)
#define MemoryDebugLogIsEnabled()                (false)

#endif

#endif