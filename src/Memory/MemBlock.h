#ifndef _MEMBLOCK_H_
#define _MEMBLOCK_H_

#include <stdint.h>
#include <stdio.h>

#define MAX_SWAP_ALLOCATION (4096)
#define MAX_SWAP_SIZE (1024l * 1024l * 2l)  // 2MB

// Abstract way of allocating a chunk of memory from conventional memory, EMS, disk swap

#pragma pack(push, 1)
struct  MemBlockHandle
{
	enum Type
	{
		Unallocated,
		Conventional,
		EMS,
		XMS,
		DiskSwap
	};

	uint8_t type;

	MemBlockHandle() : type((uint8_t)Unallocated), conventionalPointer(nullptr) {}
	MemBlockHandle(void* buffer) : type((uint8_t)Conventional), conventionalPointer(buffer) {}
	void* GetPtr();
	void* GetPtrDebug(const char* file, unsigned line);
	
	template <typename T>
	inline T Get() { return (T)GetPtr(); }
	template <typename T>
	inline T GetDebug(const char* file, unsigned line) { return (T)GetPtrDebug(file, line); }
	void Commit();

	bool IsAllocated() const { return type > (uint8_t)Unallocated && type <= (uint8_t)DiskSwap; }

	union
	{
		void* conventionalPointer;
		long swapFilePosition;

		struct
		{
			uint16_t emsPage;
			uint16_t emsPageOffset;
		};
		struct
		{
			uint32_t xmsPointer : 22;
			uint32_t xmsLength : 10;
		};
	};
};
#pragma pack(pop)

class LinearAllocator;

class MemBlockAllocator
{
public:
	MemBlockAllocator();

	void Init();
	void Shutdown();

	MemBlockHandle Allocate(uint16_t size);
	MemBlockHandle AllocString(const char* inString);

	long TotalAllocated() { return totalAllocated; }
	long SwapAllocated() { return swapFileLength; }

	void Reset();

private:
	friend struct MemBlockHandle;
	void* AccessSwap(MemBlockHandle& handle);
	void CommitSwap(MemBlockHandle& handle);

	FILE* swapFile;
	long swapFileLength;
	void* swapBuffer;
	long lastSwapRead;
	long maxSwapSize;
	long totalAllocated;
};


#endif
