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

#ifndef _APP_H_
#define _APP_H_

#include <stdio.h>
#include <time.h>
#include "Parser.h"
#include "Page.h"
#include "URL.h"
#include "Interface.h"
#include "Render.h"
#include "HTTP.h"

#ifndef ENABLE_NETWORK_STATS
#define ENABLE_NETWORK_STATS 0
#endif

#if ENABLE_NETWORK_STATS
#define AppNetworkStatsLog App::LogNetworkStats
#else
#define AppNetworkStatsLog(...) ((void)0)
#endif

#ifdef _WIN32
#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>
#define PATH_MAX MAX_PATH
#endif

#define MAX_PAGE_HISTORY_BUFFER_SIZE MAX_URL_LENGTH
#define APP_LOAD_BUFFER_SIZE 512
#define UPDATE_TIME_SLICE (CLOCKS_PER_SEC / 5)		// 200ms time slices for rendering / parsing content buffers
#ifdef __DOS__
#define DEFAULT_BULK_PUMP_BYTES 4096UL
#else
#define DEFAULT_BULK_PUMP_BYTES 0UL
#endif

class HTTPRequest;
struct HTTPOptions;

struct LoadTask
{
	LoadTask()
	: type(LocalFile)
	, fs(NULL)
	, debugDumpFile(NULL)
	, downloadFile(NULL)
	, bytesDownloaded(0)
	, contentSize(0)
	, downloadComplete(false)
	, stoppedBeforeComplete(false)
	, stoppedByConsumer(false)
{
}

	void Load(HTTPRequest::RequestType requestType, const char* url, HTTPOptions* options = NULL, int responseTimeoutSeconds = 0, FILE* downloadTarget = NULL);
	void Stop();
	bool HasContent();
	bool IsBusy();
	bool NeedsNetworkIdle();
	size_t GetContent(char* buffer, size_t count);
	const char* GetURL();
	const char* GetContentType();
	long GetContentSize();
	long GetBytesDownloaded();
	bool IsDownloadComplete();
	void MarkStoppedByConsumer();
	bool WasStoppedBeforeComplete();
	void ClearTransferState();

	enum Type
	{
		LocalFile,
		RemoteFile,
	};

	URL url;
	Type type;

	union
	{
		FILE* fs;
		HTTPRequest* request;
	};

	FILE* debugDumpFile;
	FILE* downloadFile;
	long bytesDownloaded;
	long contentSize;
	bool downloadComplete;
	bool stoppedBeforeComplete;
	bool stoppedByConsumer;
};

struct Widget;

struct AppConfig
{
	bool loadImages : 1;
	bool dumpPage : 1;
	bool invertScreen : 1;
	bool useSwap : 1;
	bool useEMS : 1;
	bool useXMS : 1;
	bool debugMemoryLog : 1;
	bool transliterateCyrillic : 1;
	bool legacyNetworkPump : 1;
	bool pageDrain : 1;

 
	bool networkStats : 1;
 

	bool loadJpeg : 1;
	bool fastJpegPalette : 1;
	unsigned int linearAllocatorChunkSize;
	unsigned long bulkPumpBytes;
};

class App
{
public:
	App();
	~App();

	void Run(int argc, char* argv[]);
	void Close() { running = false; }
	void OpenURL(HTTPRequest::RequestType requestType, const char* url, HTTPOptions* options = NULL);

	void PreviousPage();
	void NextPage();

	void StopLoad();
	void ReloadPage();

	void BeginFileDownload(const char* savePath);
	void CancelFileDownload();
	void DownloadURL(const char* url);
	void ShowErrorPage(const char* message);
	bool IsBulkTransferActive() const { return bulkTransferActive; }
	void GetNetworkStatusBarInfo(long& bytesReceived, bool& sending, bool& receiving);
	void DebugPumpNetwork();

	static App& Get() { return *app; }
 
	static void LogNetworkStats(const char* fmt, ...);
 

	Page page;
	PageRenderer pageRenderer;
	HTMLParser parser;
	AppInterface ui;
	static AppConfig config;

	LoadTask pageLoadTask;
	LoadTask pageContentLoadTask;

	void LoadImageNodeContent(Node* node);
	void ShowImage(Node* node);
	bool IsShowingImage(Node* node) const { return showingImage && node == loadTaskTargetNode; }

private:
	void ResetPage();
	void RequestNewPage(HTTPRequest::RequestType requestType, const char* url, HTTPOptions* options = NULL);
	void AddPageHistoryEntry(const char* url);

	void ShowNoHTTPSPage();
	void ShowDownloadDialogPage();
	void ShowRequestedDownloadDialogPage();
	void ShowDownloadProgressPage(const char* savePath);
	void FinishFileDownload();
	void SetBulkTransferActive(bool active);
	void PumpBulkTransfer();
	void MaybeShowPageLoadTime();
	void StartRequestedImage();
	void FinishRequestedImage();

#if ENABLE_NETWORK_STATS
	void MaybeLogBulkTransferStats(bool force = false);
	void LogLoadTaskNetStats(const char* name, LoadTask& task, bool force = false);
	void MaybeLogLoopNetStats(bool force = false);
	void LogZeroReadNetStats(const char* name, LoadTask& task, clock_t& lastLogTime, bool includeTarget = false);
#endif

	void HandleEmptyRead(const char* name, LoadTask& task, clock_t& lastLogTime, bool includeTarget = false);
	void UpdateIdleNetwork();

	bool requestedNewPage;
	bool requestedDownload;
	bool bulkTransferActive;
	bool restartImageLoadFromRoot;
	Node* loadTaskTargetNode;
	Node* pendingImage;
	bool showingImage;
	bool running;

	char pageHistoryBuffer[MAX_PAGE_HISTORY_BUFFER_SIZE];
	char* pageHistoryPtr;

	static App* app;

	clock_t bulkTransferStartTime;
	clock_t bulkTransferFirstByteTime;
	clock_t pageLoadStartTime;
	bool pageLoadTimingActive;

	long pageNetworkCompletedBytes;

#if ENABLE_NETWORK_STATS
	clock_t bulkTransferLastStatsTime;
	long bulkTransferLastStatsBytes;
	unsigned long bulkTransferReadCalls;
	unsigned long bulkTransferZeroReads;
	unsigned long bulkTransferPumpCalls;

	int pageLoadStatsStatus;
	int pageContentStatsStatus;
	char pageLoadStatsText[48];
	char pageContentStatsText[48];
	long pageLoadStatsBytes;
	long pageContentStatsBytes;
	clock_t loopStatsTime;
#endif

	/*
		These are kept even when ENABLE_NETWORK_STATS == 0 because App.cpp still
		passes them into HandleEmptyRead(). In non-netstats builds they are only
		dummy throttle state and are not used for file logging.
	*/
	clock_t pageLoadStatsTime;
	clock_t pageContentStatsTime;

	char loadBuffer[APP_LOAD_BUFFER_SIZE];
};

#endif
