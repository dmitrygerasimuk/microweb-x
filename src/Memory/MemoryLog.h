#ifndef _MEMORY_LOG_H_
#define _MEMORY_LOG_H_

#ifdef MW_DEBUG_MEMORY_LOG

void MemoryDebugLog(const char* fmt, ...);
void MemoryDebugLogSetEnabled(bool enabled);
void MemoryDebugLogEnableFromArgs(int argc, char* argv[]);
bool MemoryDebugLogIsEnabled();

#else

#define MemoryDebugLog(...)                      ((void)0)

#define MemoryDebugLogSetEnabled(enabled)        ((void)0)
#define MemoryDebugLogEnableFromArgs(argc, argv) ((void)0)
#define MemoryDebugLogIsEnabled()                (false)

#endif

#endif
