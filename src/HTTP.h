#ifndef HTTP_H_
#define HTTP_H_

#include <time.h>
#include "Platform.h"
#include "URL.h"

#define HOSTNAME_LEN        (80)
#define PATH_LEN           (MAX_URL_LENGTH)
#define LINE_BUFFER_SIZE 512

#define RESPONSE_MOVED_PERMANENTLY 301
#define RESPONSE_MOVED_TEMPORARILY 302
#define RESPONSE_SEE_OTHER 303
#define RESPONSE_TEMPORARY_REDIRECTION 307
#define RESPONSE_PERMANENT_REDIRECT 308

#define MAX_CONTENT_TYPE_LENGTH 32
#define MAX_COOKIE_HEADER_LENGTH 256
#define MAX_HTTP_REDIRECTS 8
#define MAX_HTTP_HEADER_RETRIES 1
#define HTTP_HEADER_STALL_RETRY_SECONDS 7

#define HTTP_RESPONSE_TIMEOUT_SECONDS 20
#define HTTP_RESPONSE_TIMEOUT (HTTP_RESPONSE_TIMEOUT_SECONDS * CLOCKS_PER_SEC)
#define HTTP_CONTENT_RESPONSE_TIMEOUT_SECONDS 8

struct HTTPOptions
{
	HTTPOptions() : postContentType(0), contentData(0), headerParams(0), keepAlive(false)
	{
	}
	
	const char* postContentType;
	const char* contentData;
	const char* headerParams;
	bool keepAlive;
};

class HTTPRequest
{
public:
	enum Status
	{
		Stopped,
		Connecting,
		Downloading,
		Finished,
		Error,
		UnsupportedHTTPS
	};
	
	enum RequestType
	{
		Get,
		Post
	};

	HTTPRequest();

	void Open(RequestType requestType, char* url, HTTPOptions* options = NULL);

	HTTPRequest::Status GetStatus() { return status; }
	size_t ReadData(char* buffer, size_t count);
	void Stop();
	void Update();
	const char* GetStatusString();
	const char* GetURL() { return url.url; }
	const char* GetContentType() { return contentType; }
	int GetResponseCode() const { return responseCode; }
	long GetContentSize() { return contentSize; }
	long GetBytesDownloaded() { return bytesDownloaded; }
	bool IsSending() const;
	bool IsReceiving() const;
	bool UsesSocket(const NetworkTCPSocket* socket) const { return sock == socket; }
	void SetResponseTimeoutSeconds(int seconds);
	void SetRejectHTTPSRedirects(bool reject);
	void SetAllowIdleFinish(bool allow);

private:
	enum InternalStatus
	{
		InvalidState,

		// Errors
		InvalidPort,
		InvalidProtocol,
		SocketCreationError,
		SocketConnectionError,
		HeaderSendError,
		ContentReceiveError,
		UnsupportedHTTPError,
		MalformedHTTPVersionLineError,
		WriteLineError,
		TimedOut,
		HostNameResolveError,
		TooManyRedirects,
		RedirectURLTooLong,

		// Connection states
		QueuedDNSRequest,
		WaitingDNSResolve,
		CreatingSocket,
		OpeningSocket,
		ConnectingSocket,
		SendHeaders,
		SendContent,
		ReceiveHeaderResponse,
		ReceiveHeaderContent,
		ReceiveContent,
		ParseChunkHeaderLineBreak,
		ParseChunkHeader
	};

	void MarkError(InternalStatus statusError);
	void HandleClosedContentSocket();
	bool ReadLine();
	void WriteLine(const char* fmt, ...);
	bool SendPendingWrites();
	bool SendRequestContent();

	void Reset();
	void CloseSocket();
	void OpenInternal(RequestType requestType, char* url, HTTPOptions* options, bool keepRedirectState);
	void ResetTimeOutTimer();
	void LogCookieRejected(const char* reason, const char* headerValue);
	void StoreCookie(const char* headerValue);
	bool AppendMatchingCookies(char* buffer, int bufferLength);
	bool IsRedirectResponse() const;

	HTTPRequest::Status status;
	InternalStatus internalStatus;

	URL url;

	// Original target. Used for Host header and cookie matching.
	char hostname[HOSTNAME_LEN];
	char path[PATH_LEN];
	char requestPath[PATH_LEN];

	// Actual TCP endpoint. May be hostname, HTTP_PROXY, HTTPS_PROXY, or CRYPTO_PROXY.
	char connectHostname[HOSTNAME_LEN];

	NetworkAddress hostAddr;
	uint16_t serverPort;
	uint16_t connectPort;

	bool urlIsHTTPS;
	bool usingProxyRequest;
	bool usingCryptoProxy;

	NetworkTCPSocket* sock;
	int responseCode;
	int redirectCount;
	int headerRetryCount;
	char redirectLocation[MAX_URL_LENGTH];
	RequestType redirectRequestType;
	char contentType[MAX_CONTENT_TYPE_LENGTH];

	HTTPOptions* requestOptions;

	char lineBuffer[LINE_BUFFER_SIZE];
	int lineBufferSize;
	int lineBufferSendPos;
	int contentSendPos;
	clock_t lastSendActivityTime;
	clock_t lastReceiveActivityTime;

	long contentRemaining;
	long contentSize;
	long bytesDownloaded;
	clock_t responseTimeoutTicks;
	bool rejectHTTPSRedirects;
	bool allowIdleFinish;

	long chunkSizeRemaining;
	bool usingChunkedTransfer;
	
	clock_t timeout;
	RequestType requestType;
};

#endif
