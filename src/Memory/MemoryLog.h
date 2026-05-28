#ifndef _MEMORY_LOG_H_
#define _MEMORY_LOG_H_

#ifdef MW_DEBUG_MEMORY_LOG

void MemoryDebugLog(const char* fmt, ...);
void MemoryDebugLogSetEnabled(bool enabled);
void MemoryDebugLogEnableFromArgs(int argc, char* argv[]);
bool MemoryDebugLogIsEnabled();

#else

/*
    Disabled memory log.

    For MSVC use a real variadic no-op macro, because Debug /Od may keep
    unresolved references from the old "if (1) {} else ..." trick.

    For old Open Watcom, keep the old pattern if variadic macros are risky.
*/

#if defined(_MSC_VER)
    #define MemoryDebugLog(...)                  ((void)0)
#else
    void MemoryDebugLog(const char* fmt, ...);
    #define MemoryDebugLog if (1) {} else MemoryDebugLog
#endif

#define MemoryDebugLogSetEnabled(enabled)        ((void)0)
#define MemoryDebugLogEnableFromArgs(argc, argv) ((void)0)
#define MemoryDebugLogIsEnabled()                (false)

#endif

#endif