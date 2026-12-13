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

#include <direct.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "App.h"
#include "Platform.h"
#include "HTTP.h"
#include "Image/Decoder.h"
#include "Image/Png.h"
#include "Memory/Memory.h"
#include "Memory/MemoryLog.h"
#include "Nodes/ImgNode.h"

#ifndef ENABLE_NETWORK_STATS
#define ENABLE_NETWORK_STATS 0
#endif

App* App::app;
AppConfig App::config;

static char pendingDownloadPath[PATH_MAX + 1];
static char pendingDownloadURL[MAX_URL_LENGTH];
static char requestURLScratch[MAX_URL_LENGTH];
static char loadTaskURLScratch[MAX_URL_LENGTH];

static bool ContentTargetNeedsProcessing(Node* node)
{
	if (!node || node->type != Node::Image)
	{
		return false;
	}

	ImageNode::Data* image = static_cast<ImageNode::Data*>(node);
	ImageDecoder* decoder = ImageDecoder::Get();
	return image->state == ImageNode::DownloadingContent
		&& decoder && decoder->NeedsProcessingTick();
}

static void CopyURLScratch(char* dest, const char* src)
{
	if (!src)
	{
		dest[0] = '\0';
		return;
	}

	if (dest != src)
	{
		strncpy(dest, src, MAX_URL_LENGTH - 1);
		dest[MAX_URL_LENGTH - 1] = '\0';
	}
}

static void FormatByteCount(char* buffer, int bufferSize, long bytes)
{
	if (bytes < 1000)
	{
		snprintf(buffer, bufferSize, "%ld B", bytes);
	}
	else if (bytes < 1000000l)
	{
		snprintf(buffer, bufferSize, "%ld KB", bytes / 1000);
	}
	else
	{
		snprintf(buffer, bufferSize, "%ld MB", bytes / 1000000l);
	}
}

static void FormatLoadProgress(char* buffer, int bufferSize, const char* prefix, LoadTask& loadTask)
{
	char downloaded[16];
	char total[16];
	long contentSize = loadTask.GetContentSize();
	FormatByteCount(downloaded, sizeof(downloaded), loadTask.GetBytesDownloaded());
	if (contentSize > 0)
	{
		FormatByteCount(total, sizeof(total), contentSize);
		snprintf(buffer, bufferSize, "%s %s/%s", prefix, downloaded, total);
	}
	else
	{
		snprintf(buffer, bufferSize, "%s %s", prefix, downloaded);
	}
}

static long CalculateTransferSpeedKbps(long bytes, clock_t elapsedTicks)
{
	if (elapsedTicks <= 0)
	{
		return 0;
	}
	return ((bytes / 1024L) * CLOCKS_PER_SEC) / (long)elapsedTicks;
}

static void FormatDownloadProgress(char* buffer, int bufferSize, LoadTask& loadTask, clock_t startTicks, clock_t now)
{
	char progress[48];
	FormatLoadProgress(progress, sizeof(progress), "Downloading", loadTask);
	long speedKbps = CalculateTransferSpeedKbps(loadTask.GetBytesDownloaded(), startTicks ? (now - startTicks) : 0);
	if (speedKbps > 0)
	{
		snprintf(buffer, bufferSize, "%s [%ld KB/s]", progress, speedKbps);
	}
	else
	{
		snprintf(buffer, bufferSize, "%s", progress);
	}
}

static void FormatDownloadResult(char* buffer, int bufferSize, long bytes, clock_t elapsedTicks)
{
	char downloaded[16];
	FormatByteCount(downloaded, sizeof(downloaded), bytes);
	if (elapsedTicks <= 0)
	{
		elapsedTicks = 1;
	}

	long elapsedMs = ((long)elapsedTicks * 1000L) / CLOCKS_PER_SEC;
	if (elapsedMs <= 0)
	{
		elapsedMs = 1;
	}
	long seconds = elapsedMs / 1000L;
	long tenths = (elapsedMs % 1000L) / 100L;
	long speedKbps = CalculateTransferSpeedKbps(bytes, elapsedTicks);
	snprintf(buffer, bufferSize, "Download complete: %s in %ld.%ld sec (%ld KB/s)", downloaded, seconds, tenths, speedKbps);
}

static void FormatPageLoadResult(char* buffer, int bufferSize, clock_t elapsedTicks)
{
	long elapsedMs = ((long)elapsedTicks * 1000L) / CLOCKS_PER_SEC;
	if (elapsedMs <= 0)
	{
		elapsedMs = 1;
	}

	if (elapsedMs < 1000L)
	{
		snprintf(buffer, bufferSize, "Page loaded in %ld ms", elapsedMs);
	}
	else
	{
		long seconds = elapsedMs / 1000L;
		long tenths = (elapsedMs % 1000L) / 100L;
		snprintf(buffer, bufferSize, "Page loaded in %ld.%ld sec", seconds, tenths);
	}
}

static void UpdateNetworkStatusTaskActivity(LoadTask& task, bool& sending, bool& receiving)
{
	if (task.type != LoadTask::RemoteFile)
	{
		return;
	}
	if (!task.request)
	{
		return;
	}

	bool taskSending = task.request->IsSending();
	bool taskReceiving = task.request->IsReceiving();
	sending = sending || taskSending;
	receiving = receiving || taskReceiving;
}

static long GetNetworkStatusTaskBytes(LoadTask& task)
{
	if (task.type == LoadTask::RemoteFile)
	{
		return task.GetBytesDownloaded();
	}
	return 0;
}

void App::GetNetworkStatusBarInfo(long& bytesReceived, bool& sending, bool& receiving)
{
	long pageLoadBytes = GetNetworkStatusTaskBytes(pageLoadTask);
	long contentBytes = GetNetworkStatusTaskBytes(pageContentLoadTask);

	sending = false;
	receiving = false;
	UpdateNetworkStatusTaskActivity(pageLoadTask, sending, receiving);
	UpdateNetworkStatusTaskActivity(pageContentLoadTask, sending, receiving);

	bytesReceived = pageNetworkCompletedBytes + pageLoadBytes + contentBytes;
}

static unsigned long ParseByteSize(const char* value)
{
	if (!value || !*value)
	{
		return 0;
	}
	char* end = NULL;
	unsigned long size = strtoul(value, &end, 10);
	if (!size)
	{
		return 0;
	}
	if (end && (*end == 'k' || *end == 'K'))
	{
		size *= 1024;
	}
	else if (size <= 64)
	{
		size *= 1024;
	}
	return size;
}

static unsigned int ParseLinearAllocatorChunkSize(const char* value)
{
	return (unsigned int)ParseByteSize(value);
}

static bool IsCommandLineArg(const char* value, const char* arg)
{
	if (!value || !arg)
	{
		return false;
	}
	if (*value == '-' || *value == '/')
	{
		value++;
	}
	if (*arg == '-' || *arg == '/')
	{
		arg++;
	}
	return !stricmp(value, arg);
}

#if ENABLE_NETWORK_STATS
#include <stdarg.h>

static void NetworkStatsReset()
{
	FILE* file = fopen("NETSTAT.TXT", "w");
	if (!file)
	{
		file = fopen("C:\\NETSTAT.TXT", "w");
	}
	if (file)
	{
		fprintf(file, "NETSTAT enabled\n");
		fclose(file);
	}
}

static void NetworkStatsVLog(const char* fmt, va_list args)
{
	FILE* file = fopen("NETSTAT.TXT", "a");
	if (!file)
	{
		file = fopen("C:\\NETSTAT.TXT", "a");
	}
	if (!file)
	{
		return;
	}

	vfprintf(file, fmt, args);
	fprintf(file, "\n");
	fclose(file);
}

void App::LogNetworkStats(const char* fmt, ...)
{
	va_list args;
	va_start(args, fmt);
	NetworkStatsVLog(fmt, args);
	va_end(args);
}

static void NetworkStatsLog(const char* fmt, ...)
{
	va_list args;
	va_start(args, fmt);
	NetworkStatsVLog(fmt, args);
	va_end(args);
}

static const char* NetworkStatsTaskName(LoadTask* task)
{
	if (task == &App::Get().pageLoadTask)
	{
		return "page";
	}
	if (task == &App::Get().pageContentLoadTask)
	{
		return "content";
	}
	return "task";
}

#endif

static void PumpNetwork()
{
	if (!App::config.legacyNetworkPump && !App::Get().IsBulkTransferActive() && Platform::network)
	{
		Platform::network->Update();
	}
}

void App::DebugPumpNetwork()
{
	const bool pageBusy = pageLoadTask.IsBusy();
	const bool contentBusy = pageContentLoadTask.IsBusy();

#if ENABLE_NETWORK_STATS
	if (config.networkStats)
	{
		NetworkStatsLog("manual-network ticks=%ld pageBusy=%d contentBusy=%d pageStatus=\"%s\" contentStatus=\"%s\"",
			(long)clock(),
			pageBusy ? 1 : 0,
			contentBusy ? 1 : 0,
			(pageLoadTask.type == LoadTask::RemoteFile && pageLoadTask.request) ? pageLoadTask.request->GetStatusString() : "local",
			(pageContentLoadTask.type == LoadTask::RemoteFile && pageContentLoadTask.request) ? pageContentLoadTask.request->GetStatusString() : "local");
		if (Platform::network)
		{
			Platform::network->LogDriverStats("manual-network");
		}
	}
#endif

	if (pageBusy)
	{
		StopLoad();
		requestedNewPage = false;
		requestedDownload = false;
		ui.SetStatusMessage("Network load stopped", StatusBarNode::GeneralStatus);
		return;
	}

	if (contentBusy)
	{
		pageLoadTimingActive = false;
		pageContentLoadTask.MarkStoppedByConsumer();
		pageContentLoadTask.Stop();
		ui.SetStatusMessage("Network content stopped", StatusBarNode::GeneralStatus);
		return;
	}

	PumpNetwork();
}

App::App() 
	: page(*this), pageRenderer(*this), parser(page), ui(*this)
{
	app = this;
	requestedNewPage = false;
	requestedDownload = false;
	bulkTransferActive = false;
	restartImageLoadFromRoot = false;
	pendingImage = nullptr;
	showingImage = false;
	loadTaskTargetNode = nullptr;
	running = false;

	bulkTransferStartTime = 0;
	bulkTransferFirstByteTime = 0;
	pageLoadStartTime = 0;
	pageLoadTimingActive = false;

	pageNetworkCompletedBytes = 0;

	pageLoadStatsTime = 0;
	pageContentStatsTime = 0;

#if ENABLE_NETWORK_STATS
	bulkTransferLastStatsTime = 0;
	bulkTransferLastStatsBytes = 0;
	bulkTransferReadCalls = 0;
	bulkTransferZeroReads = 0;
	bulkTransferPumpCalls = 0;
	pageLoadStatsStatus = -1;
	pageContentStatsStatus = -1;
	pageLoadStatsText[0] = '\0';
	pageContentStatsText[0] = '\0';
	pageLoadStatsBytes = -1;
	pageContentStatsBytes = -1;
	loopStatsTime = 0;
#endif

	memset(pageHistoryBuffer, 0, MAX_PAGE_HISTORY_BUFFER_SIZE);
	pageHistoryPtr = pageHistoryBuffer;
}

App::~App()
{
	ImageDecoder::Destroy();
	PngDecoder::ReleaseSharedBuffers();
	app = NULL;
}

void App::ResetPage()
{
	pendingImage = nullptr;
	showingImage = false;
	loadTaskTargetNode = nullptr;
	restartImageLoadFromRoot = false;
	ImageDecoder::Destroy();
	PngDecoder::ReleaseSharedBuffers();
	StylePool::Get().Reset();
	page.Reset();
	parser.Reset();
	pageRenderer.Reset();
	ui.Reset();
	pageRenderer.RefreshAll();
}

void App::Run(int argc, char* argv[])
{
	running = true;
	char* targetURL = nullptr;
	config.loadImages = true;
	config.dumpPage = false;
	config.useSwap = false;
	config.useEMS = true;
	config.useXMS = true;
	config.debugMemoryLog = false;
	config.transliterateCyrillic = false;
	config.legacyNetworkPump = false;
	config.pageDrain = false;

#if ENABLE_NETWORK_STATS
	config.networkStats = false;
#endif

	config.loadJpeg = true;
	config.fastJpegPalette = true;
	config.bulkPumpBytes = DEFAULT_BULK_PUMP_BYTES;
	config.linearAllocatorChunkSize = LinearAllocator::DefaultChunkSize();

	if (argc > 1)
	{
		for (int n = 1; n < argc; n++)
		{
#if ENABLE_NETWORK_STATS
			if (IsCommandLineArg(argv[n], "netstats") || IsCommandLineArg(argv[n], "netstat") ||
				IsCommandLineArg(argv[n], "downloadstats"))
			{
				config.networkStats = true;
			}
			else
#endif
			if (*argv[n] != '-' && *argv[n] != '/')
			{
				if (!targetURL)
				{
					targetURL = argv[n];
				}
			}
			else if (IsCommandLineArg(argv[n], "noimages"))
			{
				config.loadImages = false;
			}
			else if (IsCommandLineArg(argv[n], "dumppage"))
			{
				config.dumpPage = true;
			}
			else if (IsCommandLineArg(argv[n], "invert"))
			{
				config.invertScreen = true;
			}
			else if (IsCommandLineArg(argv[n], "useswap"))
			{
				config.useSwap = true;
			}
			else if (IsCommandLineArg(argv[n], "noems"))
			{
				config.useEMS = false;
			}
			else if (IsCommandLineArg(argv[n], "noxms"))
			{
				config.useXMS = false;
			}
			else if (IsCommandLineArg(argv[n], "debug") || IsCommandLineArg(argv[n], "debugmem") ||
				IsCommandLineArg(argv[n], "memlog") || IsCommandLineArg(argv[n], "bootlog"))
			{
				config.debugMemoryLog = true;
			}
			else if (IsCommandLineArg(argv[n], "translit") || IsCommandLineArg(argv[n], "transliterate"))
			{
				config.transliterateCyrillic = true;
			}
			else if (IsCommandLineArg(argv[n], "netlegacy"))
			{
				config.legacyNetworkPump = true;
			}
			else if (IsCommandLineArg(argv[n], "pagedrain"))
			{
				config.pageDrain = true;
			}
			else if (IsCommandLineArg(argv[n], "jpegfast") || IsCommandLineArg(argv[n], "jpgfast"))
			{
				config.fastJpegPalette = true;
			}
			else if (IsCommandLineArg(argv[n], "jpegbest") || IsCommandLineArg(argv[n], "jpgbest"))
			{
				config.fastJpegPalette = false;
			}
			else if (strstr(argv[n], "-bulkpump=") == argv[n] || strstr(argv[n], "/bulkpump=") == argv[n])
			{
				config.bulkPumpBytes = ParseByteSize(argv[n] + 10);
			}
			else if (strstr(argv[n], "-linalloc=") == argv[n] || strstr(argv[n], "/linalloc=") == argv[n])
			{
				unsigned int chunkSize = ParseLinearAllocatorChunkSize(argv[n] + 10);
				if (chunkSize)
				{
					config.linearAllocatorChunkSize = chunkSize;
				}
			}
			else if (IsCommandLineArg(argv[n], "linalloc") && n + 1 < argc)
			{
				unsigned int chunkSize = ParseLinearAllocatorChunkSize(argv[n + 1]);
				if (chunkSize)
				{
					config.linearAllocatorChunkSize = chunkSize;
					n++;
				}
			}
		}
	}

	MemoryDebugLogSetEnabled(config.debugMemoryLog);

#if ENABLE_NETWORK_STATS
	if (config.networkStats)
	{
		NetworkStatsReset();
		NetworkStatsLog("config netlegacy=%d pagedrain=%d jpeg=%d jpegfast=%d bulkpump=%lu clocksPerSec=%ld",
			config.legacyNetworkPump, config.pageDrain, config.loadJpeg, config.fastJpegPalette,
			config.bulkPumpBytes, (long)CLOCKS_PER_SEC);
		pageLoadStatsStatus = -1;
		pageContentStatsStatus = -1;
		pageLoadStatsText[0] = '\0';
		pageContentStatsText[0] = '\0';
		pageLoadStatsBytes = -1;
		pageContentStatsBytes = -1;
		pageLoadStatsTime = clock();
		pageContentStatsTime = pageLoadStatsTime;
		loopStatsTime = pageLoadStatsTime;
	}
#endif

#if ENABLE_NETWORK_STATS
	int netStatsEnabled = config.networkStats;
#else
	int netStatsEnabled = 0;
#endif

	MemoryDebugLog("BOOT app config parsed images=%d ems=%d xms=%d swap=%d netlegacy=%d pagedrain=%d netstats=%d jpeg=%d jpegfast=%d bulkpump=%lu",
		config.loadImages, config.useEMS, config.useXMS, config.useSwap, config.legacyNetworkPump,
		config.pageDrain, netStatsEnabled, config.loadJpeg, config.fastJpegPalette, config.bulkPumpBytes);

	MemoryManager::pageAllocator.SetChunkSize(config.linearAllocatorChunkSize);
	MemoryDebugLog("LINALLOC config chunk=%u", (unsigned)MemoryManager::pageAllocator.GetChunkSize());
	MemoryDebugLog("BOOT memblock init begin");
	MemoryManager::pageBlockAllocator.Init();
	MemoryDebugLog("BOOT memblock init done");

	if (config.loadImages)
	{
		MemoryDebugLog("BOOT image decoder allocate begin");
		ImageDecoder::Allocate();
		MemoryDebugLog("BOOT image decoder allocate done");
	}

	MemoryDebugLog("BOOT style pool init begin");
	StylePool::Get().Init();
	MemoryDebugLog("BOOT style pool init done");
	MemoryDebugLog("BOOT ui init begin");
	ui.Init();
	MemoryDebugLog("BOOT ui init done");
	MemoryDebugLog("BOOT page reset begin");
	page.Reset();
	MemoryDebugLog("BOOT page reset done");
	MemoryDebugLog("BOOT page renderer init begin");
	pageRenderer.Init();
	MemoryDebugLog("BOOT page renderer init done");

	if (targetURL)
	{
		MemoryDebugLog("BOOT initial open url begin");
		OpenURL(HTTPRequest::Get, targetURL);
		MemoryDebugLog("BOOT initial open url done");
	}
	else
	{
		MemoryDebugLog("BOOT initial focus address begin");
		ui.FocusNode(ui.addressBarNode);
		MemoryDebugLog("BOOT initial focus address done");
	}

	bool firstLoop = true;
	MemoryDebugLog("BOOT app main loop begin");

	while (running)
	{
		if (firstLoop)
		{
			MemoryDebugLog("BOOT first loop platform update begin");
		}

		Platform::Update();

		if (firstLoop)
		{
			MemoryDebugLog("BOOT first loop platform update done");
			MemoryDebugLog("BOOT first loop mouse refresh begin");
		}

		Platform::input->RefreshMouse();

		if (firstLoop)
		{
			MemoryDebugLog("BOOT first loop mouse refresh done");
		}

#if ENABLE_NETWORK_STATS
		LogLoadTaskNetStats("page", pageLoadTask);
		LogLoadTaskNetStats("content", pageContentLoadTask);
#endif

		bool pageLoadHasContent = pageLoadTask.HasContent();

		if (firstLoop)
		{
			MemoryDebugLog("BOOT first loop page load begin has=%d requested=%d parserFinished=%d download=%d",
				pageLoadHasContent, requestedNewPage, parser.IsFinished(), pageLoadTask.downloadFile != NULL);
		}

		if (pageLoadHasContent)
		{
			if (firstLoop)
			{
				MemoryDebugLog("BOOT first loop page load content begin");
			}

			if (requestedNewPage)
			{
				if (firstLoop)
				{
					MemoryDebugLog("BOOT first loop page load requested begin");
				}

				if (pageLoadTask.downloadFile)
				{
					ui.SetStatusMessage("Downloading content...", StatusBarNode::GeneralStatus);
				}
				else if (requestedDownload)
				{
					if (pageLoadTask.type == LoadTask::RemoteFile && pageLoadTask.request)
					{
						ShowRequestedDownloadDialogPage();
					}
					else
					{
						ShowErrorPage("Download is only available for remote URLs");
					}
					requestedDownload = false;
				}
				else
				{
					ResetPage();
					page.pageURL = pageLoadTask.GetURL();
					ui.UpdateAddressBar(page.pageURL);
					loadTaskTargetNode = page.GetRootNode();
					ui.SetStatusMessage("Parsing page content...", StatusBarNode::GeneralStatus);
					if (!parser.SetContentType(pageLoadTask.GetContentType()))
					{
						if (pageLoadTask.type == LoadTask::RemoteFile)
						{
							ShowDownloadDialogPage();
						}
						else
						{
							ShowErrorPage("Unsupported file format");
						}
					}
				}

				requestedNewPage = false;

				if (firstLoop)
				{
					MemoryDebugLog("BOOT first loop page load requested done");
				}
			}

			if (firstLoop)
			{
				MemoryDebugLog("BOOT first loop page load read begin");
			}

			bool drainPageLoad = config.pageDrain && !pageLoadTask.downloadFile && pageLoadTask.type == LoadTask::RemoteFile;
			clock_t loadEndTime = clock() + UPDATE_TIME_SLICE;
			size_t totalBytesRead = 0;
			unsigned long bulkBytesSincePump = 0;

			if (drainPageLoad)
			{
				PumpNetwork();
			}

			do 
			{
				size_t bytesRead = pageLoadTask.GetContent(loadBuffer, APP_LOAD_BUFFER_SIZE);
				if (bytesRead)
				{
					totalBytesRead += bytesRead;

					if (pageLoadTask.downloadFile)
					{
						if (!bulkTransferFirstByteTime)
						{
							bulkTransferFirstByteTime = clock();

#if ENABLE_NETWORK_STATS
							if (config.networkStats)
							{
								long setupMs = ((long)(bulkTransferFirstByteTime - bulkTransferStartTime) * 1000L) / CLOCKS_PER_SEC;
								NetworkStatsLog("firstByte ticks=%ld setupMs=%ld", (long)(bulkTransferFirstByteTime - bulkTransferStartTime), setupMs);
							}
#endif
						}

						fwrite(loadBuffer, 1, bytesRead, pageLoadTask.downloadFile);

#if ENABLE_NETWORK_STATS
						bulkTransferReadCalls++;
#endif

						bulkBytesSincePump += bytesRead;
						if (config.bulkPumpBytes && bulkBytesSincePump >= config.bulkPumpBytes)
						{
							PumpBulkTransfer();
							bulkBytesSincePump = 0;
						}
					}
					else
					{
						if (pageLoadTask.debugDumpFile)
						{
							fwrite(loadBuffer, 1, bytesRead, pageLoadTask.debugDumpFile);
						}
						parser.Parse(loadBuffer, bytesRead);
					}
				}
				else
				{
					if (pageLoadTask.downloadFile && pageLoadTask.IsDownloadComplete())
					{
						FinishFileDownload();
						break;
					}

					HandleEmptyRead("page", pageLoadTask, pageLoadStatsTime);
					break;
				}

				if (!pageLoadTask.downloadFile)
				{
					PumpNetwork();
				}

				Platform::input->RefreshMouse();
			} while (clock() < loadEndTime && !Platform::input->HasInputPending());

			if (firstLoop)
			{
				MemoryDebugLog("BOOT first loop page load read done bytes=%u", (unsigned)totalBytesRead);
			}

			if (totalBytesRead && pageLoadTask.type == LoadTask::RemoteFile)
			{
				char statusMessage[96];
				if (pageLoadTask.downloadFile && pageLoadTask.IsDownloadComplete())
				{
					FinishFileDownload();
				}
				else if (!pageLoadTask.downloadFile && pageLoadTask.IsDownloadComplete())
				{
					ui.SetStatusMessage("Loading complete", StatusBarNode::GeneralStatus);
				}
				else
				{
					if (pageLoadTask.downloadFile)
					{
						clock_t startTicks = bulkTransferFirstByteTime ? bulkTransferFirstByteTime : bulkTransferStartTime;
						FormatDownloadProgress(statusMessage, sizeof(statusMessage), pageLoadTask, startTicks, clock());
					}
					else
					{
						FormatLoadProgress(statusMessage, sizeof(statusMessage), "Loading", pageLoadTask);
					}
					ui.SetStatusMessage(statusMessage, StatusBarNode::GeneralStatus);
				}

				if (pageLoadTask.downloadFile)
				{
#if ENABLE_NETWORK_STATS
					MaybeLogBulkTransferStats();
#endif
				}
			}
		}
		else
		{
			if (firstLoop)
			{
				MemoryDebugLog("BOOT first loop page load empty begin requested=%d busy=%d parserFinished=%d",
					requestedNewPage, pageLoadTask.IsBusy(), parser.IsFinished());
			}

			if (requestedNewPage)
			{
				if (pageLoadTask.type == LoadTask::RemoteFile)
				{
					if (!pageLoadTask.request)
					{
						if (Platform::network->IsConnected())
						{
							ShowErrorPage("Failed to make network request");
						}
						else
						{
							ShowErrorPage("No network interface available");
						}
						requestedNewPage = false;
						requestedDownload = false;
					}
					else if (pageLoadTask.request->GetStatus() == HTTPRequest::Error)
					{
						ShowErrorPage(pageLoadTask.request->GetStatusString());
						requestedNewPage = false;
						requestedDownload = false;
					}
					else if (pageLoadTask.request->GetStatus() == HTTPRequest::UnsupportedHTTPS)
					{
						ShowNoHTTPSPage();
						requestedNewPage = false;
						requestedDownload = false;
					}
					else if (requestedDownload && pageLoadTask.request->GetStatus() == HTTPRequest::Finished)
					{
						ShowRequestedDownloadDialogPage();
						requestedNewPage = false;
						requestedDownload = false;
					}
				}
				else if (pageLoadTask.type == LoadTask::LocalFile)
				{
					ui.UpdateAddressBar(pageLoadTask.GetURL());
					ShowErrorPage("File not found");
					requestedNewPage = false;
					requestedDownload = false;
				}
			}
			else if (pageLoadTask.downloadFile)
			{
				if (!pageLoadTask.IsBusy())
				{
					FinishFileDownload();
				}
			}
			else if (!parser.IsFinished())
			{
				if (firstLoop)
				{
					MemoryDebugLog("BOOT first loop parser finish call begin");
				}

				parser.Finish();

				if (firstLoop)
				{
					MemoryDebugLog("BOOT first loop parser finish call done");
				}
			}

			if (firstLoop)
			{
				MemoryDebugLog("BOOT first loop page load empty done");
			}
		}

		if (firstLoop)
		{
			MemoryDebugLog("BOOT first loop page load done");
		}

		if (bulkTransferActive && !pageLoadTask.downloadFile)
		{
			SetBulkTransferActive(false);
		}

		bool pageContentHasContent = pageContentLoadTask.HasContent();
		bool contentNeedsProcessing = !pageContentHasContent && loadTaskTargetNode
			&& ContentTargetNeedsProcessing(loadTaskTargetNode);

		if (firstLoop)
		{
			MemoryDebugLog("BOOT first loop content load begin has=%d busy=%d target=%p",
				pageContentHasContent, pageContentLoadTask.IsBusy(), loadTaskTargetNode);
		}

		HTTPRequest* imageRequest = showingImage && pageContentLoadTask.type == LoadTask::RemoteFile
			? pageContentLoadTask.request : nullptr;
		bool httpError = imageRequest && imageRequest->GetStatus() != HTTPRequest::Connecting
			&& imageRequest->GetResponseCode() >= 400;
		if (pageContentHasContent && !httpError)
		{
			clock_t contentLoadEndTime = clock() + UPDATE_TIME_SLICE;
			size_t totalBytesRead = 0;

			do
			{
				size_t bytesRead = pageContentLoadTask.GetContent(loadBuffer, APP_LOAD_BUFFER_SIZE);
				if (bytesRead)
				{
					totalBytesRead += bytesRead;

					if (!loadTaskTargetNode)
					{
				#if ENABLE_NETWORK_STATS
						if (config.networkStats)
						{
							NetworkStatsLog("content read without target ticks=%ld bytes=%u",
								(long)clock(),
								(unsigned)bytesRead);
						}
				#endif
						pageContentLoadTask.Stop();
						break;
					}

					bool stillProcessing = loadTaskTargetNode->Handler().ParseContent(loadTaskTargetNode, loadBuffer, bytesRead);
if (!stillProcessing)
{
	pageContentLoadTask.MarkStoppedByConsumer();
	pageContentLoadTask.Stop();
}
#if ENABLE_NETWORK_STATS
if (!stillProcessing && config.networkStats)
{
	NetworkStatsLog("content consumer-stop ticks=%ld target=%p bytes=%ld size=%ld",
		(long)clock(),
		loadTaskTargetNode,
		pageContentLoadTask.GetBytesDownloaded(),
		pageContentLoadTask.GetContentSize());
}
#endif
				}
				else
				{
					if (ContentTargetNeedsProcessing(loadTaskTargetNode))
					{
						loadTaskTargetNode->Handler().ParseContent(loadTaskTargetNode, NULL, 0);
					}
					HandleEmptyRead("content", pageContentLoadTask, pageContentStatsTime, true);
					break;
				}

				PumpNetwork();
				Platform::input->RefreshMouse();
			} while (clock() < contentLoadEndTime && !Platform::input->HasInputPending());

			if (totalBytesRead && pageContentLoadTask.type == LoadTask::RemoteFile)
			{
				char statusMessage[64];
				ImageDecoder* decoder = ImageDecoder::Get();

				if (decoder && decoder->GetState() == ImageDecoder::Cancelled)
				{
					ui.SetStatusMessage("Image decode cancelled", StatusBarNode::GeneralStatus);
				}
				else if (decoder && decoder->NeedsProcessingTick())
				{
					ui.SetStatusMessage("Image Decode (Press ESC to cancel)", StatusBarNode::GeneralStatus);
				}
				else if (pageContentLoadTask.IsDownloadComplete())
				{
					ui.SetStatusMessage("Image loaded", StatusBarNode::GeneralStatus);

#if ENABLE_NETWORK_STATS
					if (config.networkStats)
					{
						NetworkStatsLog("content image-loaded ticks=%ld bytes=%ld target=%p",
							(long)clock(), pageContentLoadTask.GetBytesDownloaded(), loadTaskTargetNode);
					}
#endif
				}
				else
				{
					FormatLoadProgress(statusMessage, sizeof(statusMessage), "Loading image", pageContentLoadTask);
					ui.SetStatusMessage(statusMessage, StatusBarNode::GeneralStatus);
				}
			}
		}
		else if (contentNeedsProcessing)
		{
			loadTaskTargetNode->Handler().ParseContent(loadTaskTargetNode, NULL, 0);
		}
		else if(httpError || !pageContentLoadTask.IsBusy())
		{
			if (firstLoop)
			{
				MemoryDebugLog("BOOT first loop content load idle begin target=%p", loadTaskTargetNode);
			}

			if (loadTaskTargetNode)
			{
				if (showingImage)
				{
					FinishRequestedImage();
				}
				else if (pageContentLoadTask.WasStoppedBeforeComplete())
				{
			#if ENABLE_NETWORK_STATS
					if (config.networkStats)
					{
						NetworkStatsLog("content interrupted skip-finish ticks=%ld target=%p bytes=%ld size=%ld layoutFinished=%d",
							(long)clock(),
							loadTaskTargetNode,
							pageContentLoadTask.GetBytesDownloaded(),
							pageContentLoadTask.GetContentSize(),
							page.layout.IsFinished());
					}
			#endif

					pageContentLoadTask.Stop();
					pageContentLoadTask.ClearTransferState();
					loadTaskTargetNode = nullptr;
					restartImageLoadFromRoot = false;
				}
				else
				{
			#if ENABLE_NETWORK_STATS
					if (config.networkStats)
					{
						NetworkStatsLog("content finish begin ticks=%ld target=%p layoutFinished=%d",
							(long)clock(), loadTaskTargetNode, page.layout.IsFinished());
					}
			#endif

					Node* nextLoadStartNode = restartImageLoadFromRoot ? page.GetRootNode() : loadTaskTargetNode;
					restartImageLoadFromRoot = false;

					loadTaskTargetNode->Handler().FinishContent(loadTaskTargetNode, pageContentLoadTask);
					pageNetworkCompletedBytes += GetNetworkStatusTaskBytes(pageContentLoadTask);

					pageContentLoadTask.Stop();
					pageContentLoadTask.ClearTransferState();

					loadTaskTargetNode = page.ProcessNextLoadTask(nextLoadStartNode, pageContentLoadTask);

			#if ENABLE_NETWORK_STATS
					if (config.networkStats)
					{
						NetworkStatsLog("content finish done ticks=%ld next=%p layoutFinished=%d pageMemErr=%d",
							(long)clock(), loadTaskTargetNode, page.layout.IsFinished(), MemoryManager::pageAllocator.GetError());
					}
			#endif

					if (!loadTaskTargetNode && page.layout.IsFinished())
					{
						if (MemoryManager::pageAllocator.GetError())
						{
							page.GetApp().ui.SetStatusMessage("Out of memory when loading page", StatusBarNode::GeneralStatus);
						}
						else
						{
							page.GetApp().ui.ClearStatusMessage(StatusBarNode::GeneralStatus);
						}
					}
				}
			}

			if (firstLoop)
			{
				MemoryDebugLog("BOOT first loop content load idle done");
			}
		}

		if (firstLoop)
		{
			MemoryDebugLog("BOOT first loop content load done");
		}

		if (firstLoop)
		{
			MemoryDebugLog("BOOT first loop layout update begin");
		}

		PumpNetwork();
		page.layout.Update();

		if (firstLoop)
		{
			MemoryDebugLog("BOOT first loop layout update done");
			MemoryDebugLog("BOOT first loop renderer update begin");
		}

		PumpNetwork();
		pageRenderer.Update();

		if (firstLoop)
		{
			MemoryDebugLog("BOOT first loop renderer update done");
			MemoryDebugLog("BOOT first loop ui update begin");
		}

		MaybeShowPageLoadTime();
		if (pendingImage && !loadTaskTargetNode && page.layout.IsFinished() && !pageLoadTask.IsBusy() && !requestedNewPage)
			StartRequestedImage();

		PumpNetwork();
		ui.Update();

		UpdateIdleNetwork();

#if ENABLE_NETWORK_STATS
		MaybeLogLoopNetStats();
#endif

		ui.UpdateStatusBarNetwork();

		if (firstLoop)
		{
			MemoryDebugLog("BOOT first loop ui update done");
			firstLoop = false;
		}
	}
}

void LoadTask::Load(HTTPRequest::RequestType requestType, const char* targetURL, HTTPOptions* options, int responseTimeoutSeconds, FILE* downloadTarget)
{
	CopyURLScratch(loadTaskURLScratch, targetURL);
	targetURL = loadTaskURLScratch;

	Stop();
downloadFile = downloadTarget;
	bytesDownloaded = 0;
contentSize = 0;
downloadComplete = false;
stoppedBeforeComplete = false;
stoppedByConsumer = false;
url.url[0] = '\0';


	if (!targetURL || !*targetURL)
	{
		type = LoadTask::LocalFile;
		fs = NULL;
		return;
	}

	url = targetURL;

	if (strstr(url.url, "http://") == url.url)
	{
		type = LoadTask::RemoteFile;
	}
	else if (strstr(url.url, "file://") == url.url)
	{
		type = LoadTask::LocalFile;
		fs = fopen(url.url + 7, "rb");
	}
	else if (strstr(url.url, "://"))
	{
		type = LoadTask::RemoteFile;
	}
	else
	{
		type = LoadTask::LocalFile;
		fs = fopen(targetURL, "rb");

		if (fs)
		{
			snprintf(url.url, MAX_URL_LENGTH, "file://%s", targetURL);
			url.url[MAX_URL_LENGTH - 1] = '\0';
		}
		else
		{
			if (targetURL[0] >= 'A' && targetURL[0] <= 'z' && targetURL[1] == ':' && targetURL[2] == '\\')
			{
				type = LoadTask::LocalFile;
				fs = NULL;
			}
			else
			{
				type = LoadTask::RemoteFile;
				snprintf(url.url, MAX_URL_LENGTH, "http://%s", targetURL);
				url.url[MAX_URL_LENGTH - 1] = '\0';
			}
		}
	}

	url.url[MAX_URL_LENGTH - 1] = '\0';
	url.CleanUp();

#if ENABLE_NETWORK_STATS
	if (App::config.networkStats)
	{
		NetworkStatsLog("task-open %s ticks=%ld type=%d url=\"%.120s\"",
			NetworkStatsTaskName(this), (long)clock(), (int)type, url.url);
	}
#endif

	if (type == LoadTask::RemoteFile)
	{
		request = Platform::network->CreateRequest();
		if (request)
		{
			request->SetRejectHTTPSRedirects(this == &App::Get().pageContentLoadTask);

			request->SetAllowIdleFinish(this == &App::Get().pageLoadTask && !downloadFile);

			if (responseTimeoutSeconds <= 0)
			{
				responseTimeoutSeconds = this == &App::Get().pageContentLoadTask ?
					HTTP_CONTENT_RESPONSE_TIMEOUT_SECONDS :
					HTTP_RESPONSE_TIMEOUT_SECONDS;
			}

			request->SetResponseTimeoutSeconds(responseTimeoutSeconds);
			request->Open(requestType, url.url, options);

			if (App::config.dumpPage && this == &App::Get().pageLoadTask)
			{
				debugDumpFile = fopen("dump.htm", "wb");
			}
		}
	}
}


void LoadTask::Stop()
{
#if ENABLE_NETWORK_STATS
	if (App::config.networkStats)
	{
		NetworkStatsLog("task-stop %s ticks=%ld type=%d bytes=%ld size=%ld status=\"%s\" done=%d",
			NetworkStatsTaskName(this), (long)clock(), (int)type, GetBytesDownloaded(), GetContentSize(),
			(type == LoadTask::RemoteFile && request) ? request->GetStatusString() : "local",
			IsDownloadComplete() ? 1 : 0);
	}
#endif

	if (type == LoadTask::RemoteFile && request)
{
#ifdef MW_DEBUG_MEMORY_LOG
	if (this == &App::Get().pageContentLoadTask)
	{
		MemoryDebugLog("Image HTTP=%d type=%s bytes=%ld size=%ld status=%s url=%s",
			request->GetResponseCode(), request->GetContentType(), request->GetBytesDownloaded(),
			request->GetContentSize(), request->GetStatusString(), request->GetURL());
	}
#endif
	HTTPRequest::Status status = request->GetStatus();

	bytesDownloaded = request->GetBytesDownloaded();
	contentSize = request->GetContentSize();

	downloadComplete = downloadComplete ||
		status == HTTPRequest::Finished ||
		(contentSize > 0 && bytesDownloaded >= contentSize);

	if (!downloadComplete &&
		(status == HTTPRequest::Connecting ||
		 status == HTTPRequest::Downloading))
	{
		stoppedBeforeComplete = true;
	}
}

	if (debugDumpFile)
	{
		fclose(debugDumpFile);
		debugDumpFile = NULL;
	}

	if (downloadFile)
	{
		fclose(downloadFile);
		downloadFile = NULL;
	}

	switch (type)
	{
	case LoadTask::LocalFile:
		if (fs)
		{
			fclose(fs);
			fs = nullptr;
		}
		break;

	case LoadTask::RemoteFile:
		if (request)
		{
			request->Stop();
			Platform::network->DestroyRequest(request);
			request = nullptr;
		}
		break;
	}
}

void LoadTask::MarkStoppedByConsumer()
{
	stoppedByConsumer = true;
}

bool LoadTask::WasStoppedBeforeComplete()
{
	return stoppedBeforeComplete && !stoppedByConsumer;
}

void LoadTask::ClearTransferState()
{
	bytesDownloaded = 0;
	contentSize = 0;
	downloadComplete = false;
	stoppedBeforeComplete = false;
	stoppedByConsumer = false;
}

const char* LoadTask::GetURL()
{
	if (type == LoadTask::RemoteFile && request)
	{
		return request->GetURL();
	}
	return url.url;
}

bool LoadTask::IsBusy()
{
	return NeedsNetworkIdle() || HasContent();
}

bool LoadTask::NeedsNetworkIdle()
{
	return type == LoadTask::RemoteFile && request && request->GetStatus() == HTTPRequest::Connecting;
}

bool LoadTask::HasContent()
{
	if (type == LoadTask::LocalFile)
	{
		return (fs && !feof(fs));
	}
	else if (type == LoadTask::RemoteFile)
	{
		return (request && request->GetStatus() == HTTPRequest::Downloading);
	}
	return false;
}


size_t LoadTask::GetContent(char* buffer, size_t count)
{
	if (type == LoadTask::LocalFile)
	{
		if (fs)
		{
			size_t bytesRead = fread(buffer, 1, count, fs);
			if (bytesRead)
			{
				bytesDownloaded += (long)bytesRead;
				if (feof(fs))
				{
					fclose(fs);
					fs = NULL;
					downloadComplete = true;
				}
				return bytesRead;
			}

			fclose(fs);
			fs = NULL;
			downloadComplete = true;
		}
	}
	else if (type == LoadTask::RemoteFile)
	{
		if (request)
		{ 
			switch (request->GetStatus())
			{
			case HTTPRequest::Downloading:
			{
				size_t bytesRead = request->ReadData(buffer, count);
				bytesDownloaded = request->GetBytesDownloaded();
				contentSize = request->GetContentSize();
				downloadComplete = request->GetStatus() == HTTPRequest::Finished || (contentSize > 0 && bytesDownloaded >= contentSize);
				return bytesRead;
			}

			case HTTPRequest::Error:
				Stop();
				break;

			case HTTPRequest::Finished:
				bytesDownloaded = request->GetBytesDownloaded();
				contentSize = request->GetContentSize();
				downloadComplete = true;
				if (downloadFile)
				{
					break;
				}
				Stop();
				break;

			case HTTPRequest::Stopped:
	bytesDownloaded = request->GetBytesDownloaded();
	contentSize = request->GetContentSize();
	Stop();
	break;
			}
		}
	}
	return 0;
}

const char* LoadTask::GetContentType()
{
	if (type == LoadTask::RemoteFile)
	{
		if (request)
		{
			return request->GetContentType();
		}
		return "";
	}
	else
	{
		const char* extension = url.url + strlen(url.url);
		while (extension > url.url)
		{
			extension--;
			if (*extension == '.')
			{
				extension++;
				if (!stricmp(extension, "gif"))
				{
					return "image/gif";
				}
				else if (!stricmp(extension, "png"))
				{
					return "image/png";
				}
				else if (!stricmp(extension, "jpeg") || !stricmp(extension, "jpg"))
				{
					return "image/jpeg";
				}
				else if (!stricmp(extension, "htm") || !stricmp(extension, "html"))
				{
					return "text/html";
				}
				return "text/plain";
			}
		}
		return "text/html";
	}
}

long LoadTask::GetContentSize()
{
	if (type == LoadTask::RemoteFile && request)
	{
		return request->GetContentSize();
	}
	return contentSize;
}

long LoadTask::GetBytesDownloaded()
{
	if (type == LoadTask::RemoteFile && request)
	{
		return request->GetBytesDownloaded();
	}
	return bytesDownloaded;
}

bool LoadTask::IsDownloadComplete()
{
	if (type == LoadTask::RemoteFile && request)
	{
		long requestContentSize = request->GetContentSize();
		long requestBytesDownloaded = request->GetBytesDownloaded();
		return downloadComplete || request->GetStatus() == HTTPRequest::Finished || (requestContentSize > 0 && requestBytesDownloaded >= requestContentSize);
	}
	return downloadComplete;
}

void App::RequestNewPage(HTTPRequest::RequestType requestType, const char* url, HTTPOptions* options)
{
	CopyURLScratch(requestURLScratch, url);
	url = requestURLScratch;

	if (!url || !*url)
		return;

	StopLoad();
	pageNetworkCompletedBytes = 0;
	requestedDownload = false;
	pageLoadStartTime = clock();
	pageLoadTimingActive = true;
	pageLoadTask.Load(requestType, url, options);
	requestedNewPage = true;
	loadTaskTargetNode = nullptr;

	if (pageLoadTask.type == LoadTask::RemoteFile && pageLoadTask.request)
	{
		ui.SetStatusMessage("Connecting to server...", StatusBarNode::GeneralStatus);
	}
}

void App::OpenURL(HTTPRequest::RequestType requestType, const char* url, HTTPOptions* options)
{
	CopyURLScratch(requestURLScratch, url);
	RequestNewPage(requestType, requestURLScratch, options);
	AddPageHistoryEntry(requestURLScratch);
}

static size_t SafeStringLength(const char* text, size_t maxLength)
{
	size_t length = 0;

	if (!text)
	{
		return 0;
	}

	while (length < maxLength && text[length])
	{
		length++;
	}

	return length;
}

static long HistoryPtrOffset(const char* ptr, const char* base)
{
	return (long)(ptr - base);
}

static void LogHistoryState(const char* stage, const char* url, char* pageHistoryBuffer, char* pageHistoryPtr)
{
	MemoryDebugLog("HISTORY %s ptrOfs=%ld bufStart=%p ptr=%p url=\"%.96s\"",
		stage,
		HistoryPtrOffset(pageHistoryPtr, pageHistoryBuffer),
		pageHistoryBuffer,
		pageHistoryPtr,
		url ? url : "");
}


void App::AddPageHistoryEntry(const char* url)
{
	if (!url || !*url)
	{
		MemoryDebugLog("HISTORY skip empty url=%p", url);
		return;
	}

	LogHistoryState("begin", url, pageHistoryBuffer, pageHistoryPtr);

	if (pageHistoryPtr < pageHistoryBuffer ||
		pageHistoryPtr >= pageHistoryBuffer + MAX_PAGE_HISTORY_BUFFER_SIZE)
	{
		MemoryDebugLog("HISTORY bad ptr reset ptrOfs=%ld",
			HistoryPtrOffset(pageHistoryPtr, pageHistoryBuffer));

		pageHistoryPtr = pageHistoryBuffer;
		memset(pageHistoryBuffer, 0, MAX_PAGE_HISTORY_BUFFER_SIZE);
	}

	size_t urlLength = SafeStringLength(url, MAX_URL_LENGTH - 1);
	if (urlLength == 0)
	{
		MemoryDebugLog("HISTORY skip zero urlLength");
		return;
	}

	if (url[urlLength] != '\0')
	{
		MemoryDebugLog("HISTORY url truncated originalOverLimit=1 urlLength=%u max=%u url=\"%.96s\"",
			(unsigned)urlLength,
			(unsigned)(MAX_URL_LENGTH - 1),
			url);
	}

	size_t urlStringLength = urlLength + 1;

	MemoryDebugLog("HISTORY input urlLength=%u entrySize=%u ptrOfs=%ld",
		(unsigned)urlLength,
		(unsigned)urlStringLength,
		HistoryPtrOffset(pageHistoryPtr, pageHistoryBuffer));

	if (*pageHistoryPtr)
	{
		size_t currentLength = SafeStringLength(pageHistoryPtr,
			(size_t)((pageHistoryBuffer + MAX_PAGE_HISTORY_BUFFER_SIZE) - pageHistoryPtr));

		if (pageHistoryPtr[currentLength] != '\0')
		{
			MemoryDebugLog("HISTORY current entry unterminated ptrOfs=%ld currentLength=%u reset",
				HistoryPtrOffset(pageHistoryPtr, pageHistoryBuffer),
				(unsigned)currentLength);

			pageHistoryPtr = pageHistoryBuffer;
			memset(pageHistoryBuffer, 0, MAX_PAGE_HISTORY_BUFFER_SIZE);
		}
		else
		{
			pageHistoryPtr += currentLength + 1;

			MemoryDebugLog("HISTORY advanced ptr currentLength=%u newPtrOfs=%ld",
				(unsigned)currentLength,
				HistoryPtrOffset(pageHistoryPtr, pageHistoryBuffer));
		}
	}

	if (pageHistoryPtr < pageHistoryBuffer ||
		pageHistoryPtr > pageHistoryBuffer + MAX_PAGE_HISTORY_BUFFER_SIZE)
	{
		MemoryDebugLog("HISTORY ptr out after advance reset ptrOfs=%ld",
			HistoryPtrOffset(pageHistoryPtr, pageHistoryBuffer));

		pageHistoryPtr = pageHistoryBuffer;
		memset(pageHistoryBuffer, 0, MAX_PAGE_HISTORY_BUFFER_SIZE);
	}

	while (pageHistoryPtr + urlStringLength > pageHistoryBuffer + MAX_PAGE_HISTORY_BUFFER_SIZE)
	{
		size_t firstLength = SafeStringLength(pageHistoryBuffer, MAX_PAGE_HISTORY_BUFFER_SIZE);

		MemoryDebugLog("HISTORY compact need=%u ptrOfs=%ld firstLength=%u",
			(unsigned)urlStringLength,
			HistoryPtrOffset(pageHistoryPtr, pageHistoryBuffer),
			(unsigned)firstLength);

		if (!firstLength || firstLength >= MAX_PAGE_HISTORY_BUFFER_SIZE)
		{
			MemoryDebugLog("HISTORY compact reset firstLength=%u",
				(unsigned)firstLength);

			pageHistoryPtr = pageHistoryBuffer;
			memset(pageHistoryBuffer, 0, MAX_PAGE_HISTORY_BUFFER_SIZE);
			break;
		}

		size_t removeLength = firstLength + 1;
		size_t remainingLength = MAX_PAGE_HISTORY_BUFFER_SIZE - removeLength;

		memmove(pageHistoryBuffer,
			pageHistoryBuffer + removeLength,
			remainingLength);

		memset(pageHistoryBuffer + remainingLength, 0, removeLength);

		if (pageHistoryPtr >= pageHistoryBuffer + removeLength)
		{
			pageHistoryPtr -= removeLength;
		}
		else
		{
			pageHistoryPtr = pageHistoryBuffer;
		}

		MemoryDebugLog("HISTORY compact done remove=%u newPtrOfs=%ld",
			(unsigned)removeLength,
			HistoryPtrOffset(pageHistoryPtr, pageHistoryBuffer));
	}

	if (pageHistoryPtr + urlStringLength > pageHistoryBuffer + MAX_PAGE_HISTORY_BUFFER_SIZE)
	{
		MemoryDebugLog("HISTORY cannot fit after compact entrySize=%u ptrOfs=%ld reset",
			(unsigned)urlStringLength,
			HistoryPtrOffset(pageHistoryPtr, pageHistoryBuffer));

		pageHistoryPtr = pageHistoryBuffer;
		memset(pageHistoryBuffer, 0, MAX_PAGE_HISTORY_BUFFER_SIZE);
	}

	memcpy(pageHistoryPtr, url, urlLength);
	pageHistoryPtr[urlLength] = '\0';

	char* clearStart = pageHistoryPtr + urlStringLength;
	if (clearStart < pageHistoryBuffer + MAX_PAGE_HISTORY_BUFFER_SIZE)
	{
		memset(clearStart,
			0,
			(size_t)((pageHistoryBuffer + MAX_PAGE_HISTORY_BUFFER_SIZE) - clearStart));
	}

	MemoryDebugLog("HISTORY stored ptrOfs=%ld urlLength=%u url=\"%.96s\"",
		HistoryPtrOffset(pageHistoryPtr, pageHistoryBuffer),
		(unsigned)urlLength,
		pageHistoryPtr);

	LogHistoryState("end", url, pageHistoryBuffer, pageHistoryPtr);
}


void App::DownloadURL(const char* url)
{
	if (!url || !*url)
	{
		ui.SetStatusMessage("No URL to download", StatusBarNode::GeneralStatus);
		return;
	}

	RequestNewPage(HTTPRequest::Get, url);
	requestedDownload = true;
	AddPageHistoryEntry(pageLoadTask.GetURL());
}

void App::StopLoad()
{
	pendingImage = nullptr;
	showingImage = false;
	SetBulkTransferActive(false);
	requestedDownload = false;
	restartImageLoadFromRoot = false;
	pageLoadTimingActive = false;

	pageContentLoadTask.Stop();
	pageLoadTask.Stop();

	loadTaskTargetNode = nullptr;
}

void App::MaybeShowPageLoadTime()
{
	if (!pageLoadTimingActive
		|| requestedNewPage
		|| requestedDownload
		|| pageLoadTask.downloadFile
		|| pageLoadTask.IsBusy()
		|| pageContentLoadTask.IsBusy()
		|| loadTaskTargetNode
		|| !parser.IsFinished()
		|| !page.layout.IsFinished()
		|| pageRenderer.IsRendering())
	{
		return;
	}

	pageLoadTimingActive = false;

	if (MemoryManager::pageAllocator.GetError())
	{
		return;
	}

	char statusMessage[48];
	FormatPageLoadResult(statusMessage, sizeof(statusMessage), clock() - pageLoadStartTime);
	ui.SetStatusMessage(statusMessage, StatusBarNode::GeneralStatus);
}

void App::FinishFileDownload()
{
	if (!pageLoadTask.downloadFile)
	{
		return;
	}

	char downloadResult[96];
	long downloadedBytes = pageLoadTask.GetBytesDownloaded();
	clock_t now = clock();
	clock_t startTicks = bulkTransferFirstByteTime ? bulkTransferFirstByteTime : bulkTransferStartTime;
	clock_t downloadTicks = startTicks ? (now - startTicks) : 0;
	FormatDownloadResult(downloadResult, sizeof(downloadResult), downloadedBytes, downloadTicks);

#if ENABLE_NETWORK_STATS
	if (config.networkStats)
	{
		long elapsedMs = ((long)downloadTicks * 1000L) / CLOCKS_PER_SEC;
		NetworkStatsLog("complete bytes=%ld ticks=%ld ms=%ld", downloadedBytes, (long)downloadTicks, elapsedMs);
	}
#endif

	SetBulkTransferActive(false);
	FILE* completedFile = pageLoadTask.downloadFile;
	pageLoadTask.downloadFile = NULL;
	fclose(completedFile);
	pageLoadTask.Stop();
	ui.SetStatusMessage(downloadResult, StatusBarNode::GeneralStatus);
}

void App::SetBulkTransferActive(bool active)
{
	if (bulkTransferActive == active)
	{
		return;
	}

	bulkTransferActive = active;

	if (active)
	{
		bulkTransferStartTime = clock();
		bulkTransferFirstByteTime = 0;

#if ENABLE_NETWORK_STATS
		bulkTransferLastStatsTime = bulkTransferStartTime;
		bulkTransferLastStatsBytes = pageLoadTask.GetBytesDownloaded();
		bulkTransferReadCalls = 0;
		bulkTransferZeroReads = 0;
		bulkTransferPumpCalls = 0;

		if (config.networkStats)
		{
			NetworkStatsLog("begin bytes=%ld bulkpump=%lu", bulkTransferLastStatsBytes, config.bulkPumpBytes);
		}
#endif
	}
	else
	{
#if ENABLE_NETWORK_STATS
		MaybeLogBulkTransferStats(true);

		if (config.networkStats)
		{
			NetworkStatsLog("end bytes=%ld", pageLoadTask.GetBytesDownloaded());
		}
#endif
	}

	if (Platform::network)
	{
		Platform::network->SetBulkTransferMode(active);
	}
}

void App::PumpBulkTransfer()
{
	if (Platform::network)
	{
		Platform::network->UpdateBulkTransfer();

#if ENABLE_NETWORK_STATS
		bulkTransferPumpCalls++;
#endif
	}
}

#if ENABLE_NETWORK_STATS

void App::LogZeroReadNetStats(const char* name, LoadTask& task, clock_t& lastLogTime, bool includeTarget)
{
	clock_t now = clock();
	if ((now - lastLogTime) < (CLOCKS_PER_SEC / 2))
	{
		return;
	}
	lastLogTime = now;

	if (!config.networkStats)
	{
		return;
	}

	const char* status = "local";
	if (task.type == LoadTask::RemoteFile && task.request)
	{
		status = task.request->GetStatusString();
	}

	if (includeTarget)
	{
		NetworkStatsLog("read-zero task=%s ticks=%ld bytes=%ld status=\"%s\" target=%p",
			name, (long)now, task.GetBytesDownloaded(), status, loadTaskTargetNode);
	}
	else
	{
		NetworkStatsLog("read-zero task=%s ticks=%ld bytes=%ld status=\"%s\"",
			name, (long)now, task.GetBytesDownloaded(), status);
	}
	if (Platform::network)
	{
		Platform::network->LogDriverStats(name);
	}
}

#endif

void App::HandleEmptyRead(const char* name, LoadTask& task, clock_t& lastLogTime, bool includeTarget)
{
	if (!task.HasContent() || task.IsDownloadComplete())
	{
		return;
	}

	if (task.downloadFile)
	{
#if ENABLE_NETWORK_STATS
		bulkTransferZeroReads++;
#endif
		return;
	}

	if (Platform::network)
	{
		Platform::network->Update();
	}

#if ENABLE_NETWORK_STATS
	LogZeroReadNetStats(name, task, lastLogTime, includeTarget);
#else
	(void)name;
	(void)lastLogTime;
	(void)includeTarget;
#endif
}

void App::UpdateIdleNetwork()
{
	if (config.legacyNetworkPump || !Platform::network)
	{
		return;
	}

	if ((pageLoadTask.NeedsNetworkIdle() || pageContentLoadTask.NeedsNetworkIdle()) && !pageRenderer.IsRendering())
	{
		Platform::network->UpdateIdle();
		return;
	}

	if (!pageLoadTask.IsBusy() && !pageContentLoadTask.IsBusy()
		&& parser.IsFinished() && page.layout.IsFinished() && !pageRenderer.IsRendering())
	{
		Platform::network->UpdateIdle();
	}
}

#if ENABLE_NETWORK_STATS

void App::MaybeLogBulkTransferStats(bool force)
{
	if (!config.networkStats)
	{
		return;
	}

	clock_t now = clock();
	clock_t sampleTicks = now - bulkTransferLastStatsTime;
	if (!force && sampleTicks < (CLOCKS_PER_SEC / 2))
	{
		return;
	}

	long totalBytes = pageLoadTask.GetBytesDownloaded();
	long sampleBytes = totalBytes - bulkTransferLastStatsBytes;
	long elapsedMs = 0;
	long sampleMs = 0;
	if (CLOCKS_PER_SEC)
	{
		elapsedMs = ((long)(now - bulkTransferStartTime) * 1000L) / CLOCKS_PER_SEC;
		sampleMs = ((long)sampleTicks * 1000L) / CLOCKS_PER_SEC;
	}

	NetworkStatsLog("download ticks=%ld ms=%ld sampleTicks=%ld sampleMs=%ld bytes=%ld sample=%ld reads=%lu zero=%lu pumps=%lu bulkpump=%lu",
		(long)(now - bulkTransferStartTime), elapsedMs, (long)sampleTicks, sampleMs, totalBytes, sampleBytes,
		bulkTransferReadCalls, bulkTransferZeroReads, bulkTransferPumpCalls, config.bulkPumpBytes);

	bulkTransferLastStatsTime = now;
	bulkTransferLastStatsBytes = totalBytes;
	bulkTransferReadCalls = 0;
	bulkTransferZeroReads = 0;
	bulkTransferPumpCalls = 0;
}

void App::LogLoadTaskNetStats(const char* name, LoadTask& task, bool force)
{
	if (!config.networkStats)
	{
		return;
	}

	int* lastStatus = &pageLoadStatsStatus;
	char* lastText = pageLoadStatsText;
	long* lastBytes = &pageLoadStatsBytes;
	clock_t* lastTime = &pageLoadStatsTime;

	if (&task == &pageContentLoadTask)
	{
		lastStatus = &pageContentStatsStatus;
		lastText = pageContentStatsText;
		lastBytes = &pageContentStatsBytes;
		lastTime = &pageContentStatsTime;
	}

	int status = -1;
	const char* statusText = "local";
	const char* url = task.GetURL();

	if (task.type == LoadTask::RemoteFile)
	{
		if (task.request)
		{
			status = (int)task.request->GetStatus();
			statusText = task.request->GetStatusString();
			url = task.request->GetURL();
		}
		else
		{
			statusText = "no-request";
		}
	}
	else if (!task.fs)
	{
		statusText = "idle";
	}

	long bytes = task.GetBytesDownloaded();
	clock_t now = clock();
	bool changed = status != *lastStatus || strcmp(statusText, lastText);
	bool progressed = bytes != *lastBytes;

	if (!force && !changed && (!progressed || (now - *lastTime) < (CLOCKS_PER_SEC / 2)))
	{
		return;
	}

	NetworkStatsLog("task %s ticks=%ld status=%d text=\"%s\" bytes=%ld size=%ld has=%d busy=%d done=%d requested=%d target=%p url=\"%.96s\"",
		name, (long)now, status, statusText, bytes, task.GetContentSize(), task.HasContent(), task.IsBusy(),
		task.IsDownloadComplete(), requestedNewPage, loadTaskTargetNode, url ? url : "");

	*lastStatus = status;
	strncpy(lastText, statusText, 47);
	lastText[47] = '\0';
	*lastBytes = bytes;
	*lastTime = now;
}

void App::MaybeLogLoopNetStats(bool force)
{
	if (!config.networkStats)
	{
		return;
	}

	clock_t now = clock();
	if (!force && (now - loopStatsTime) < (CLOCKS_PER_SEC / 2))
	{
		return;
	}

	loopStatsTime = now;

	NetworkStatsLog("loop ticks=%ld pageBusy=%d pageHas=%d contentBusy=%d contentHas=%d requested=%d parserFinished=%d layoutFinished=%d rendering=%d target=%p bulk=%d",
		(long)now, pageLoadTask.IsBusy(), pageLoadTask.HasContent(), pageContentLoadTask.IsBusy(),
		pageContentLoadTask.HasContent(), requestedNewPage, parser.IsFinished(), page.layout.IsFinished(),
		pageRenderer.IsRendering(), loadTaskTargetNode, bulkTransferActive);
}

#endif

void App::ShowErrorPage(const char* message)
{
	StopLoad();
	ResetPage();
	page.SetTitle("Error");
	page.pageURL = pageLoadTask.GetURL();
	ui.UpdateAddressBar(page.pageURL);
	parser.Write("<html>");
	parser.Write("<h1>Error loading page</h1>");
	parser.Write("<hr>");
	parser.Write(message);
	parser.Write("</html>");
	parser.Finish();
}

static const char* frogFindURL = "http://frogfind.com/read.php?a=";
#define FROG_FIND_URL_LENGTH 31

void App::ShowNoHTTPSPage()
{
	ResetPage();
	page.SetTitle("HTTPS unsupported");
	page.pageURL = pageLoadTask.GetURL();
	ui.UpdateAddressBar(page.pageURL);
	StopLoad();
	page.pageURL = frogFindURL;
	strncpy(page.pageURL.url + FROG_FIND_URL_LENGTH, pageLoadTask.GetURL(), MAX_URL_LENGTH - FROG_FIND_URL_LENGTH - 1);
	page.pageURL.url[MAX_URL_LENGTH - 1] = '\0';
	parser.Write("<html>");
	parser.Write("<h1>HTTPS unsupported</h1>");
	parser.Write("<hr>");
	parser.Write("Sorry this browser does not support HTTPS!<br>");
	parser.Write("<a href=\"");
	parser.Write(page.pageURL.url);
	parser.Write("\">Visit this site via FrogFind</a>");
	parser.Write("</html>");
	parser.Finish();
}

void App::PreviousPage()
{
	MemoryDebugLog("HISTORY prev begin ptrOfs=%ld current=\"%.96s\"",
		HistoryPtrOffset(pageHistoryPtr, pageHistoryBuffer),
		pageHistoryPtr);

	if (pageHistoryPtr > pageHistoryBuffer)
	{
		do
		{
			pageHistoryPtr--;
		} while (pageHistoryPtr > pageHistoryBuffer && pageHistoryPtr[-1]);

		MemoryDebugLog("HISTORY prev open ptrOfs=%ld url=\"%.96s\"",
			HistoryPtrOffset(pageHistoryPtr, pageHistoryBuffer),
			pageHistoryPtr);

		RequestNewPage(HTTPRequest::Get, pageHistoryPtr);
	}
}

void App::NextPage()
{
	MemoryDebugLog("HISTORY next begin ptrOfs=%ld current=\"%.96s\"",
		HistoryPtrOffset(pageHistoryPtr, pageHistoryBuffer),
		pageHistoryPtr);

	if (*pageHistoryPtr)
	{
		size_t currentLength = SafeStringLength(pageHistoryPtr,
			(size_t)((pageHistoryBuffer + MAX_PAGE_HISTORY_BUFFER_SIZE) - pageHistoryPtr));

		if (pageHistoryPtr[currentLength] != '\0')
		{
			MemoryDebugLog("HISTORY next abort unterminated currentLength=%u",
				(unsigned)currentLength);
			return;
		}

		char* next = pageHistoryPtr + currentLength + 1;

		if (next < pageHistoryBuffer + MAX_PAGE_HISTORY_BUFFER_SIZE && *next)
		{
			pageHistoryPtr = next;

			MemoryDebugLog("HISTORY next open ptrOfs=%ld url=\"%.96s\"",
				HistoryPtrOffset(pageHistoryPtr, pageHistoryBuffer),
				pageHistoryPtr);

			RequestNewPage(HTTPRequest::Get, pageHistoryPtr);
		}
	}
}

void App::ReloadPage()
{
	if (*pageHistoryPtr)
	{
		RequestNewPage(HTTPRequest::Get, pageHistoryPtr);
	}
}

void App::ShowImage(Node* node)
{
	// The page and all images share a single decoder. Let the current load finish.
	pendingImage = node;
	ui.SetStatusMessage("Image queued", StatusBarNode::GeneralStatus);
}

void App::StartRequestedImage()
{
	ImageNode::Data* image = static_cast<ImageNode::Data*>(pendingImage);
	pendingImage = nullptr;
	if (image->state == ImageNode::FinishedDownloadingContent)
	{
		ui.SetStatusMessage("Image loaded", StatusBarNode::GeneralStatus);
		return;
	}

	if (!ImageDecoder::Allocate(false))
	{
		ui.SetStatusMessage("Not enough memory for image decoder", StatusBarNode::GeneralStatus);
		return;
	}
	ImageDecoder::Destroy();
	if (image->IsBrokenImageWithoutDimensions() && !(image->explicitWidth.IsSet() && image->explicitHeight.IsSet()))
		image->image.width = image->image.height = 0;
	image->state = ImageNode::WaitingToDownload;
	showingImage = true;
	pageLoadTimingActive = false;
	ui.SetStatusMessage("Loading image...", StatusBarNode::GeneralStatus);
	LoadImageNodeContent(image);
	MemoryDebugLog("Show image url=%s", pageContentLoadTask.GetURL());
}

void App::FinishRequestedImage()
{
	ImageNode::Data* image = static_cast<ImageNode::Data*>(loadTaskTargetNode);
	LoadTask& task = pageContentLoadTask;
	image->Handler().FinishContent(image, task);
	HTTPRequest* request = task.type == LoadTask::RemoteFile ? task.request : nullptr;
	char message[48];
	const char* result = "Image decode failed";
	if (image->state == ImageNode::FinishedDownloadingContent)
		result = "Image loaded";
	else if (request && request->GetResponseCode() >= 400)
	{
		snprintf(message, sizeof(message), "Image: HTTP %d", request->GetResponseCode());
		result = message;
	}
	else if (request && (request->GetStatus() == HTTPRequest::Error || request->GetStatus() == HTTPRequest::UnsupportedHTTPS))
		result = request->GetStatusString();
	else if (!task.GetBytesDownloaded())
		result = task.type == LoadTask::LocalFile ? "Image file missing or empty" : "No image data";
	else if (ImageDecoder::Get() && ImageDecoder::Get()->GetState() == ImageDecoder::Cancelled)
		result = "Image decode cancelled";
	else if (!ImageDecoder::Get())
		result = "Unknown image format";

	MemoryDebugLog("Show image bytes=%ld state=%d width=%u height=%u", task.GetBytesDownloaded(),
		(int)image->state, (unsigned)image->image.width, (unsigned)image->image.height);
	pageNetworkCompletedBytes += GetNetworkStatusTaskBytes(task);
	task.Stop();
	task.ClearTransferState();
	loadTaskTargetNode = nullptr;
	if (image->state == ImageNode::FinishedDownloadingDimensions && image->HasDimensions())
	{
		// Drop the fallback text inserted when the first size probe failed.
		if (image->hasAltSibling && image->next)
		{
			image->next = image->next.Get()->next;
			image->hasAltSibling = false;
		}
		page.layout.RecalculateLayout();
		LoadImageNodeContent(image);
		return;
	}

	showingImage = false;
	pageRenderer.MarkNodeDirty(image);
	MemoryDebugLog("Show image result=%s", result);
	ui.SetStatusMessage(result, StatusBarNode::GeneralStatus);
	if (restartImageLoadFromRoot)
	{
		restartImageLoadFromRoot = false;
		LoadImageNodeContent(page.GetRootNode());
	}
}

void App::LoadImageNodeContent(Node* node)
{
	if (loadTaskTargetNode)
	{
		if (node == page.GetRootNode())
		{
			restartImageLoadFromRoot = true;
		}
		return;
	}

	loadTaskTargetNode = node;
	node->Handler().LoadContent(node, pageContentLoadTask);
}

void VideoDriver::InvertVideoOutput()
{
	if (drawSurface->format == DrawSurface::Format_1BPP)
	{
		App::config.invertScreen = !App::config.invertScreen;
		DrawContext context(drawSurface, 0, 0, screenWidth, screenHeight);
		Platform::input->HideMouse();
		context.surface->InvertRect(context, 0, 0, screenWidth, screenHeight);
		Platform::input->ShowMouse();
	}
}

void App::ShowDownloadProgressPage(const char* savePath)
{
	ResetPage();
	parser.Write("<html><body><center>");
	parser.Write("<h1>Downloading</h1>");
	parser.Write("<hr>");
	parser.Write(page.pageURL.url);
	parser.Write("<br> to ");
	parser.Write(savePath);
	parser.Write("<hr>");
	parser.Write("<form action=\"cancel://\">");
	parser.Write("<input type=\"submit\" value=\"Cancel\"/>");
	parser.Write("</form>");
	parser.Write("</center></body></html>");
	parser.Finish();
}

void App::ShowDownloadDialogPage()
{
	pageLoadTimingActive = false;

	char temp[32];
	char filename[14];

	parser.Write("<html><body><center>");
	parser.Write("<h1>Do you want to download this file?</h1>");
	parser.Write("<hr>");
	parser.Write(pageLoadTask.url.url);
	parser.Write("<br><b>Content type: ");
	parser.Write(pageLoadTask.GetContentType());

	long contentSize = pageLoadTask.request->GetContentSize();
	if (contentSize != 0)
	{
		parser.Write("<br>Size: ");

		if (contentSize < 1000)
		{
			snprintf(temp, 32, "%ld bytes", contentSize);
		}
		else if (contentSize < 1000000l)
		{
			snprintf(temp, 32, "%ld KB", contentSize / 1000);
		}
		else
		{
			snprintf(temp, 32, "%ld MB", contentSize / 1000000l);
		}
		parser.Write(temp);
	}

	const char* srcFilename = pageLoadTask.url.url;
	const char* ptr;

	while (ptr = strchr(srcFilename, '/'))
	{
		srcFilename = ptr + 1;
	}

	int filenameLength = 0;
	for (int n = 0; n < 8; n++)
	{
		if (srcFilename[n] == '\0' || srcFilename[n] == '.')
		{
			break;
		}
		filename[n] = srcFilename[n];
		filenameLength++;
	}

	if (ptr = strchr(srcFilename, '.'))
	{
		for (int n = 0; n < 4; n++)
		{
			filename[filenameLength++] = ptr[n];
		}
	}

	filename[filenameLength] = '\0';
	parser.Write("</b><hr>");
	parser.Write("<form action=\"download://\">");
	parser.Write("<input name=\"path\" type=\"text\" width=\"75%\" value=\"");

	char currentDirectory[PATH_MAX + 1];
	if (getcwd(currentDirectory, (PATH_MAX + 1)) == NULL)
	{
		parser.Write("Can't get current path: ");
		parser.Write(strerror(errno));
	}
	else
	{
		parser.Write(currentDirectory);

		if (currentDirectory[strlen(currentDirectory) - 1] != '\\')
		{
			parser.Write("\\");
		}

		parser.Write(filename);
	}

	parser.Write("\"/><br>");
	parser.Write("<br>");
	parser.Write("<input type=\"submit\" value=\"Download\"/>");
	parser.Write("</form>");
	parser.Write("</center></body></html>");
	parser.Finish();
}

void App::ShowRequestedDownloadDialogPage()
{
	ResetPage();
	page.pageURL = pageLoadTask.GetURL();
	ui.UpdateAddressBar(page.pageURL);
	loadTaskTargetNode = nullptr;
	ui.SetStatusMessage("Choose download path", StatusBarNode::GeneralStatus);
	ShowDownloadDialogPage();
	pageLoadTask.Stop();
}

void App::BeginFileDownload(const char* savePath)
{
	size_t savePathLength = SafeStringLength(savePath, PATH_MAX + 1);
	MemoryDebugLog("DOWNLOAD begin pathLen=%u", (unsigned)savePathLength);

	if (savePathLength == 0)
	{
		ui.SetStatusMessage("No download path", StatusBarNode::GeneralStatus);
		return;
	}
	if (savePathLength > PATH_MAX)
	{
		ui.SetStatusMessage("Download path too long", StatusBarNode::GeneralStatus);
		return;
	}

	memcpy(pendingDownloadPath, savePath, savePathLength);
	pendingDownloadPath[savePathLength] = '\0';

	FILE* downloadFile = fopen(pendingDownloadPath, "wb");
	if (!downloadFile)
	{
		ui.SetStatusMessage("Cannot create download file", StatusBarNode::GeneralStatus);
		return;
	}

	strncpy(pendingDownloadURL, pageLoadTask.url.url, MAX_URL_LENGTH);
	pendingDownloadURL[MAX_URL_LENGTH - 1] = '\0';

	if (!pendingDownloadURL[0])
	{
		fclose(downloadFile);
		ui.SetStatusMessage("No URL to download", StatusBarNode::GeneralStatus);
		return;
	}

	MemoryDebugLog("DOWNLOAD stop old begin");
	pageLoadTask.Stop();
	MemoryDebugLog("DOWNLOAD stop old done");

	MemoryDebugLog("DOWNLOAD progress page begin");
	ShowDownloadProgressPage(pendingDownloadPath);
	MemoryDebugLog("DOWNLOAD progress page done");

	MemoryDebugLog("DOWNLOAD load begin");
	pageLoadTask.Load(HTTPRequest::Get, pendingDownloadURL, NULL, 0, downloadFile);
	MemoryDebugLog("DOWNLOAD load done");
	requestedNewPage = true;
	SetBulkTransferActive(true);
	MemoryDebugLog("DOWNLOAD begin done");
	ui.SetStatusMessage("Connecting to server...", StatusBarNode::GeneralStatus);
}

void App::CancelFileDownload()
{
	if (pageLoadTask.downloadFile)
	{
		StopLoad();
		ui.SetStatusMessage("Download cancelled", StatusBarNode::GeneralStatus);
	}
}
