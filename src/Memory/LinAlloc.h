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

#ifndef _LINALLOC_H_
#define _LINALLOC_H_

#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <new>
#include "Alloc.h"
#include "MemoryLog.h"

#ifdef _MSC_VER
#pragma warning(disable:4996)
#endif

/*
	8K chunks are friendlier to fragmented DOS conventional heap than 16K.
	The allocator may need more chunks, but each individual new[] request is
	easier to satisfy.
*/
#define LINEAR_ALLOC_DEFAULT_CHUNK_SIZE (8 * 1024) - (32)
#define LINEAR_ALLOC_MIN_CHUNK_SIZE (1024) - (32)

/*
	If a page grows the arena beyond this amount, release the extra chunks
	on Reset(). This is important on DOS: otherwise a single huge/OOM page can
	keep 80-100K of conventional heap reserved until program exit, causing
	later PNG/JPEG temporary malloc() calls to fail.
*/
#define LINEAR_ALLOC_TRIM_THRESHOLD (32UL * 1024UL)

/*
	2-byte alignment is the best DOS compromise here.

	It removes odd addresses for structs containing words/far pointers, while
	wasting much less memory than 4-byte alignment on pages with thousands of
	small DOM/layout allocations.
*/
#define LINEAR_ALLOC_ALIGNMENT 2

class LinearAllocator : public Allocator
{
	struct Chunk
	{
		Chunk* next;
		unsigned long dataSize;
		unsigned short dataOffset;
	};

public:
	enum AllocationError
	{
		Error_None,
		Error_AllocationTooLarge,
		Error_OutOfMemory
	};

	LinearAllocator()
		: firstChunk(NULL),
		  currentChunk(NULL),
		  allocOffset(0),
		  chunkAllocationSize(LINEAR_ALLOC_DEFAULT_CHUNK_SIZE),
		  numAllocatedChunks(0),
		  totalBytesAllocated(0),
		  totalBytesUsed(0),
		  errorFlag(Error_None),
		  stickyErrorFlag(Error_None)
	{
	}

	~LinearAllocator()
	{
		MemoryDebugLog("LINALLOC shutdown chunks=%ld allocated=%ld used=%ld waste=%ld offset=%u chunkSize=%u lastErr=%u stickyErr=%u",
			numAllocatedChunks,
			totalBytesAllocated,
			totalBytesUsed,
			totalBytesAllocated - totalBytesUsed,
			(unsigned)allocOffset,
			(unsigned)chunkAllocationSize,
			(unsigned)errorFlag,
			(unsigned)stickyErrorFlag);

		for (Chunk* ptr = firstChunk; ptr;)
		{
			Chunk* next = ptr->next;
			FreeChunk(ptr);
			ptr = next;
		}
	}

	void Reset()
	{
		AllocationError oldStickyError = stickyErrorFlag;
		long oldAllocated = totalBytesAllocated;

		MemoryDebugLog("LINALLOC reset chunks=%ld allocated=%ld used=%ld waste=%ld offset=%u chunkSize=%u lastErr=%u stickyErr=%u",
			numAllocatedChunks,
			totalBytesAllocated,
			totalBytesUsed,
			totalBytesAllocated - totalBytesUsed,
			(unsigned)allocOffset,
			(unsigned)chunkAllocationSize,
			(unsigned)errorFlag,
			(unsigned)stickyErrorFlag);

		/*
			Normal reset reuses chunks for speed. But after OOM, or after a
			very large page, holding all chunks hurts DOS conventional heap.
			PNG/JPEG decoders still need temporary malloc() buffers.
		*/
		if (firstChunk && firstChunk->next &&
			(oldStickyError != Error_None || oldAllocated >= LINEAR_ALLOC_TRIM_THRESHOLD))
		{
			TrimToFirstChunk(oldStickyError, oldAllocated);
			return;
		}

		currentChunk = firstChunk;
		allocOffset = 0;
		totalBytesUsed = 0;
		errorFlag = Error_None;
		stickyErrorFlag = Error_None;
	}

	virtual void* Allocate(size_t numBytes)
	{

		if (stickyErrorFlag != Error_None)

	{
		errorFlag = stickyErrorFlag;
		return NULL;
	}
	
		if (numBytes == 0)
		{
			numBytes = 1;
		}

		numBytes = AlignSize(numBytes);

		if (numBytes > ChunkDataSize(chunkAllocationSize))
		{
			errorFlag = Error_AllocationTooLarge;
			stickyErrorFlag = Error_AllocationTooLarge;

			MemoryDebugLog("LINALLOC fail-too-large size=%lu chunkData=%u chunkSize=%u chunks=%ld allocated=%ld used=%ld",
				(unsigned long)numBytes,
				(unsigned)ChunkDataSize(chunkAllocationSize),
				(unsigned)chunkAllocationSize,
				numAllocatedChunks,
				totalBytesAllocated,
				totalBytesUsed);
			return NULL;
		}

		if (!currentChunk && !AllocateFirstChunk())
		{
			errorFlag = Error_OutOfMemory;
			stickyErrorFlag = Error_OutOfMemory;

			MemoryDebugLog("LINALLOC fail-no-current size=%lu chunks=%ld allocated=%ld used=%ld",
				(unsigned long)numBytes,
				numAllocatedChunks,
				totalBytesAllocated,
				totalBytesUsed);
			return NULL;
		}

		if (allocOffset > currentChunk->dataSize || numBytes > currentChunk->dataSize - allocOffset)
		{
			if (!currentChunk->next)
			{
				size_t nextChunkSize = 0;
				currentChunk->next = AllocateChunkForRequest(chunkAllocationSize, numBytes, nextChunkSize);

				if (!currentChunk->next)
				{
					errorFlag = Error_OutOfMemory;
					stickyErrorFlag = Error_OutOfMemory;

					MemoryDebugLog("LINALLOC fail-new-chunk size=%lu chunks=%ld allocated=%ld used=%ld waste=%ld chunkSize=%u",
						(unsigned long)numBytes,
						numAllocatedChunks,
						totalBytesAllocated,
						totalBytesUsed,
						totalBytesAllocated - totalBytesUsed,
						(unsigned)chunkAllocationSize);
					return NULL;
				}

				numAllocatedChunks++;
				totalBytesAllocated += ChunkAllocationSize(currentChunk->next);

				MemoryDebugLog("LINALLOC new-chunk chunks=%ld allocated=%ld used=%ld request=%lu chunkSize=%u data=%u offset=%u",
					numAllocatedChunks,
					totalBytesAllocated,
					totalBytesUsed,
					(unsigned long)numBytes,
					(unsigned)nextChunkSize,
					(unsigned)currentChunk->next->dataSize,
					(unsigned)currentChunk->next->dataOffset);
			}

			currentChunk = currentChunk->next;
			allocOffset = 0;
		}

		uint8_t* result = ChunkData(currentChunk) + allocOffset;

#ifdef MW_DEBUG_MEMORY_LOG
		if (((uintptr_t)result) & (LINEAR_ALLOC_ALIGNMENT - 1))
		{
			MemoryDebugLog("LINALLOC unaligned-after-align ptr=%p mod=%u size=%lu offset=%u chunk=%p chunks=%ld used=%ld dataOffset=%u",
				result,
				(unsigned)(((uintptr_t)result) & (LINEAR_ALLOC_ALIGNMENT - 1)),
				(unsigned long)numBytes,
				(unsigned)allocOffset,
				currentChunk,
				numAllocatedChunks,
				totalBytesUsed,
				(unsigned)currentChunk->dataOffset);
		}
#endif

		totalBytesUsed += (long)numBytes;
		allocOffset += numBytes;

		/*
			This is only the last allocation result.
			Do NOT clear stickyErrorFlag here: page-level OOM must stay visible
			until Reset(), otherwise Parser/Layout can miss a previous failure.
		*/
		errorFlag = Error_None;

		return NormalizeFarPointer(result);
	}

	void SetChunkSize(size_t numBytes)
	{
		if (firstChunk)
		{
			MemoryDebugLog("LINALLOC set-chunk-size ignored after allocation old=%u new=%u",
				(unsigned)chunkAllocationSize,
				(unsigned)numBytes);
			return;
		}

		chunkAllocationSize = NormalizeChunkSize(numBytes);
	}

	size_t GetChunkSize() { return chunkAllocationSize; }
	static size_t DefaultChunkSize() { return LINEAR_ALLOC_DEFAULT_CHUNK_SIZE; }

	long TotalAllocated() { return totalBytesAllocated; }
	long TotalUsed() { return totalBytesUsed; }
	long TotalWaste() { return totalBytesAllocated - totalBytesUsed; }
	long ChunkCount() { return numAllocatedChunks; }

	/*
		GetError()/HasError() are page-level sticky errors.
		Use GetLastError() only if you specifically want the result of the
		most recent allocation attempt.
	*/
	AllocationError GetError() { return stickyErrorFlag; }
	AllocationError GetLastError() { return errorFlag; }
	bool HasError() { return stickyErrorFlag != Error_None; }

private:
	static size_t AlignSize(size_t size)
	{
		return (size + (LINEAR_ALLOC_ALIGNMENT - 1)) & ~(LINEAR_ALLOC_ALIGNMENT - 1);
	}

	static uintptr_t PointerValue(void* ptr)
	{
		return (uintptr_t)ptr;
	}

	static uint8_t* AlignPointer(uint8_t* ptr)
	{
		uintptr_t value = PointerValue(ptr);
		uintptr_t aligned = (value + (LINEAR_ALLOC_ALIGNMENT - 1)) & ~(uintptr_t)(LINEAR_ALLOC_ALIGNMENT - 1);
		return ptr + (aligned - value);
	}

	static size_t NormalizeChunkSize(size_t numBytes)
	{
		if (numBytes < LINEAR_ALLOC_MIN_CHUNK_SIZE)
		{
			numBytes = LINEAR_ALLOC_MIN_CHUNK_SIZE;
		}
		if (numBytes > LINEAR_ALLOC_DEFAULT_CHUNK_SIZE)
		{
			numBytes = LINEAR_ALLOC_DEFAULT_CHUNK_SIZE;
		}
		return numBytes;
	}

	static long ChunkAllocationSize(Chunk* chunk)
	{
		return (long)chunk->dataOffset + (long)chunk->dataSize;
	}

	static size_t ChunkDataSize(size_t allocationSize)
	{
		/*
			Worst case: after the Chunk header we may need up to
			LINEAR_ALLOC_ALIGNMENT - 1 bytes of padding.
		*/
		allocationSize = NormalizeChunkSize(allocationSize);
		return allocationSize - sizeof(Chunk) - (LINEAR_ALLOC_ALIGNMENT - 1);
	}

	static uint8_t* ChunkData(Chunk* chunk)
	{
		return ((uint8_t*)chunk) + chunk->dataOffset;
	}

	static Chunk* AllocateChunk(size_t allocationSize)
	{
		allocationSize = NormalizeChunkSize(allocationSize);

		uint8_t* memory = new uint8_t[allocationSize];
		if (!memory)
		{
			return NULL;
		}

		Chunk* chunk = (Chunk*)memory;
		chunk->next = NULL;

		uint8_t* data = AlignPointer((uint8_t*)(chunk + 1));
		chunk->dataOffset = (unsigned short)(data - memory);
		chunk->dataSize = allocationSize - chunk->dataOffset;

#ifdef MW_DEBUG_MEMORY_LOG
		if (((uintptr_t)data) & (LINEAR_ALLOC_ALIGNMENT - 1))
		{
			MemoryDebugLog("LINALLOC chunk-data-unaligned chunk=%p data=%p mod=%u dataOffset=%u allocation=%u",
				chunk,
				data,
				(unsigned)(((uintptr_t)data) & (LINEAR_ALLOC_ALIGNMENT - 1)),
				(unsigned)chunk->dataOffset,
				(unsigned)allocationSize);
		}
#endif

		return chunk;
	}

	static Chunk* AllocateChunkForRequest(size_t preferredSize, size_t requestedBytes, size_t& allocatedSize)
	{
		size_t attemptSize = NormalizeChunkSize(preferredSize);

		for (;;)
		{
			if (requestedBytes <= ChunkDataSize(attemptSize))
			{
				Chunk* chunk = AllocateChunk(attemptSize);
				if (chunk)
				{
					allocatedSize = ChunkAllocationSize(chunk);
					return chunk;
				}
			}

			if (attemptSize <= LINEAR_ALLOC_MIN_CHUNK_SIZE)
			{
				break;
			}

			size_t nextSize = NormalizeChunkSize(attemptSize / 2);
			if (nextSize >= attemptSize || requestedBytes > ChunkDataSize(nextSize))
			{
				break;
			}

			attemptSize = nextSize;
		}

		allocatedSize = 0;
		return NULL;
	}

	static void FreeChunk(Chunk* chunk)
	{
		delete[] (uint8_t*)chunk;
	}

	bool AllocateFirstChunk()
	{
		currentChunk = firstChunk = AllocateChunk(chunkAllocationSize);
		if (!firstChunk)
		{
			return false;
		}

		numAllocatedChunks = 1;
		totalBytesAllocated = ChunkAllocationSize(firstChunk);

		MemoryDebugLog("LINALLOC init first=%p chunkSize=%u data=%u dataOffset=%u",
			firstChunk,
			(unsigned)chunkAllocationSize,
			(unsigned)firstChunk->dataSize,
			(unsigned)firstChunk->dataOffset);

		return true;
	}

	void TrimToFirstChunk(AllocationError oldStickyError, long oldAllocated)
	{
		if (!firstChunk)
		{
			currentChunk = NULL;
			allocOffset = 0;
			totalBytesAllocated = 0;
			totalBytesUsed = 0;
			numAllocatedChunks = 0;
			errorFlag = Error_None;
			stickyErrorFlag = Error_None;

			MemoryDebugLog("LINALLOC trim empty oldErr=%u oldAllocated=%ld",
				(unsigned)oldStickyError,
				oldAllocated);
			return;
		}

		Chunk* ptr = firstChunk->next;
		long freedChunks = 0;
		long freedBytes = 0;

		while (ptr)
		{
			Chunk* next = ptr->next;
			freedBytes += ChunkAllocationSize(ptr);
			FreeChunk(ptr);
			ptr = next;
			freedChunks++;
		}

		firstChunk->next = NULL;
		currentChunk = firstChunk;
		allocOffset = 0;
		totalBytesUsed = 0;
		numAllocatedChunks = 1;
		totalBytesAllocated = ChunkAllocationSize(firstChunk);
		errorFlag = Error_None;
		stickyErrorFlag = Error_None;

		MemoryDebugLog("LINALLOC trim oldErr=%u oldAllocated=%ld chunksFreed=%ld bytesFreed=%ld remainChunks=%ld remainAllocated=%ld chunkSize=%u",
			(unsigned)oldStickyError,
			oldAllocated,
			freedChunks,
			freedBytes,
			numAllocatedChunks,
			totalBytesAllocated,
			(unsigned)chunkAllocationSize);
	}

	Chunk* firstChunk;
	Chunk* currentChunk;
	size_t allocOffset;
	size_t chunkAllocationSize;

	long numAllocatedChunks;
	long totalBytesAllocated;
	long totalBytesUsed;		// Bytes actually used for data, including alignment padding.

	/*
		errorFlag: result of the most recent allocation attempt.
		stickyErrorFlag: page-level error, kept until Reset().
	*/
	AllocationError errorFlag;
	AllocationError stickyErrorFlag;
};

#endif
