#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <ctype.h>
#include "HTTP.h"
#include "App.h"

#define MAX_HTTP_COOKIES 16
#define MAX_COOKIE_NAME_LENGTH 32
#define MAX_COOKIE_VALUE_LENGTH 96
#define MAX_COOKIE_PATH_LENGTH 64
#define HTTP_ACTIVITY_DISPLAY_TICKS (CLOCKS_PER_SEC / 2)

struct StoredCookie
{
	bool used;
	char host[HOSTNAME_LEN];
	char path[MAX_COOKIE_PATH_LENGTH];
	char name[MAX_COOKIE_NAME_LENGTH];
	char value[MAX_COOKIE_VALUE_LENGTH];
};

static StoredCookie httpCookies[MAX_HTTP_COOKIES];
static int nextCookieSlot = 0;

static const char* SkipHeaderSpace(const char* text)
{
	while (*text == ' ' || *text == '\t')
	{
		text++;
	}
	return text;
}

static const char* HeaderValue(const char* text)
{
	const char* colon = strchr(text, ':');
	if (!colon)
	{
		return NULL;
	}
	return SkipHeaderSpace(colon + 1);
}

static void CopyCookieToken(char* dest, int destLength, const char* start, const char* end)
{
	int length = 0;
	while (start < end && length < destLength - 1)
	{
		dest[length++] = *start++;
	}
	dest[length] = '\0';
}

static bool CookieTokenFits(const char* start, const char* end, int maxLength)
{
	return end >= start && end - start < maxLength;
}

static bool CookiePathMatches(const char* requestPath, const char* cookiePath)
{
	size_t cookiePathLength = strlen(cookiePath);
	if (!cookiePathLength)
	{
		return true;
	}
	if (strncmp(requestPath, cookiePath, cookiePathLength))
	{
		return false;
	}
	if (cookiePathLength == 1 || cookiePath[cookiePathLength - 1] == '/')
	{
		return true;
	}
	return requestPath[cookiePathLength] == '\0' || requestPath[cookiePathLength] == '/';
}

static bool ParseHTTPStatusCode(const char* text, int& code)
{
	int value = 0;
	int digits = 0;
	while (*text && digits < 3 && isdigit((unsigned char)*text))
	{
		value = value * 10 + (*text - '0');
		text++;
		digits++;
	}
	if (!digits)
	{
		return false;
	}
	code = value;
	return true;
}

static bool IsRecentHTTPActivity(clock_t activityTime)
{
	return activityTime && clock() - activityTime <= HTTP_ACTIVITY_DISPLAY_TICKS;
}

HTTPRequest::HTTPRequest() : status(HTTPRequest::Stopped), internalStatus(HTTPRequest::InvalidState), sock(NULL), requestOptions(NULL), requestType(HTTPRequest::Get), responseTimeoutTicks(HTTP_RESPONSE_TIMEOUT), rejectHTTPSRedirects(false)
{
	contentType[0] = '\0';
}

void HTTPRequest::Reset()
{
	lineBufferSize = 0;
	lineBufferSendPos = -1;
	contentSendPos = 0;
	lastSendActivityTime = 0;
	lastReceiveActivityTime = 0;
	redirectLocation[0] = '\0';
	redirectRequestType = requestType;
	contentType[0] = '\0';
	contentSize = 0;
	bytesDownloaded = 0;
}

void HTTPRequest::WriteLine(const char* fmt, ...)
{
	va_list ap;
	va_start(ap, fmt);
	int maxWriteSize = LINE_BUFFER_SIZE - lineBufferSize - 2;
	int vsrc = vsnprintf(lineBuffer + lineBufferSize, maxWriteSize, fmt, ap);
	va_end(ap);

	if ((vsrc < 0) || (vsrc >= maxWriteSize))
	{
		MarkError(WriteLineError);
		lineBufferSendPos = -1;
	}
	else
	{
		if (lineBufferSendPos == -1)
		{
			lineBufferSendPos = 0;
		}
		lineBufferSize += vsrc;
		lineBuffer[lineBufferSize++] = '\r';
		lineBuffer[lineBufferSize++] = '\n';
	}
}

bool HTTPRequest::SendPendingWrites()
{
	if (sock)
	{
		if (lineBufferSendPos < 0)
		{
			return false;
		}

		int rc = sock->Send((uint8_t*)(lineBuffer + lineBufferSendPos), lineBufferSize - lineBufferSendPos);
		if (rc > 0)
		{
			lastSendActivityTime = clock();
			lineBufferSendPos += rc;
			if (lineBufferSendPos >= lineBufferSize)
			{
				lineBufferSendPos = -1;
				lineBufferSize = 0;
			}
		}
		else if (rc < 0)
		{
			MarkError(WriteLineError);
			lineBufferSendPos = -1;
		}
		return lineBufferSendPos >= 0;
	}
	return false;
}

bool HTTPRequest::SendRequestContent()
{
	if (!sock || !requestOptions || !requestOptions->contentData)
	{
		return false;
	}

	int contentLength = strlen(requestOptions->contentData);
	if (contentSendPos >= contentLength)
	{
		return false;
	}

	int rc = sock->Send((uint8_t*)(requestOptions->contentData + contentSendPos), contentLength - contentSendPos);
	if (rc > 0)
	{
		lastSendActivityTime = clock();
		contentSendPos += rc;
	}
	else if (rc < 0)
	{
		MarkError(WriteLineError);
	}
	return status != HTTPRequest::Error && contentSendPos < contentLength;
}

bool HTTPRequest::IsSending() const
{
	return IsRecentHTTPActivity(lastSendActivityTime) ||
		(sock && (lineBufferSendPos >= 0 || internalStatus == SendHeaders || internalStatus == SendContent));
}

bool HTTPRequest::IsReceiving() const
{
	return IsRecentHTTPActivity(lastReceiveActivityTime) ||
		(sock && (status == HTTPRequest::Downloading ||
		internalStatus == ReceiveHeaderResponse ||
		internalStatus == ReceiveHeaderContent ||
		internalStatus == ReceiveContent ||
		internalStatus == ParseChunkHeaderLineBreak ||
		internalStatus == ParseChunkHeader));
}

void HTTPRequest::SetResponseTimeoutSeconds(int seconds)
{
	if (seconds <= 0)
	{
		responseTimeoutTicks = HTTP_RESPONSE_TIMEOUT;
	}
	else
	{
		responseTimeoutTicks = (clock_t)seconds * CLOCKS_PER_SEC;
	}
}

void HTTPRequest::SetRejectHTTPSRedirects(bool reject)
{
	rejectHTTPSRedirects = reject;
}

void HTTPRequest::LogCookieRejected(const char* reason, const char* headerValue)
{
	if (App::config.networkStats)
	{
		App::LogNetworkStats("cookie-reject reason=%s host=\"%.80s\" path=\"%.80s\" header=\"%.120s\"",
			reason, hostname, path, headerValue);
	}
}

void HTTPRequest::StoreCookie(const char* headerValue)
{
	const char* cookieStart = SkipHeaderSpace(headerValue);
	const char* equal = strchr(cookieStart, '=');
	if (!equal || equal == cookieStart)
	{
		LogCookieRejected("malformed", headerValue);
		return;
	}

	const char* valueStart = equal + 1;
	const char* valueEnd = valueStart;
	while (*valueEnd && *valueEnd != ';')
	{
		valueEnd++;
	}

	if (!CookieTokenFits(cookieStart, equal, MAX_COOKIE_NAME_LENGTH) ||
		!CookieTokenFits(valueStart, valueEnd, MAX_COOKIE_VALUE_LENGTH))
	{
		LogCookieRejected("too-large", headerValue);
		return;
	}

	const char* pathStart = "/";
	const char* pathEnd = pathStart + 1;
	const char* attr = valueEnd;
	while (*attr)
	{
		if (*attr == ';')
		{
			attr++;
		}
		attr = SkipHeaderSpace(attr);
		if (!strnicmp(attr, "path=", 5))
		{
			pathStart = attr + 5;
			pathEnd = pathStart;
			while (*pathEnd && *pathEnd != ';')
			{
				pathEnd++;
			}
			if (!CookieTokenFits(pathStart, pathEnd, MAX_COOKIE_PATH_LENGTH))
			{
				LogCookieRejected("path-too-large", headerValue);
				return;
			}
			attr = pathEnd;
		}
		else
		{
			while (*attr && *attr != ';')
			{
				attr++;
			}
		}
	}

	int nameLength = (int)(equal - cookieStart);
	int pathLength = (int)(pathEnd - pathStart);
	int valueLength = (int)(valueEnd - valueStart);
	int slot = -1;
	bool replaced = false;
	for (int n = 0; n < MAX_HTTP_COOKIES; n++)
	{
		if (httpCookies[n].used &&
			!stricmp(httpCookies[n].host, hostname) &&
			(int)strlen(httpCookies[n].path) == pathLength &&
			!strncmp(httpCookies[n].path, pathStart, pathLength) &&
			(int)strlen(httpCookies[n].name) == nameLength &&
			!strnicmp(httpCookies[n].name, cookieStart, nameLength))
		{
			slot = n;
			replaced = true;
			break;
		}
	}
	if (slot < 0)
	{
		for (int n = 0; n < MAX_HTTP_COOKIES; n++)
		{
			if (!httpCookies[n].used)
			{
				slot = n;
				break;
			}
		}
	}
	if (slot < 0)
	{
		slot = nextCookieSlot++;
		if (nextCookieSlot >= MAX_HTTP_COOKIES)
		{
			nextCookieSlot = 0;
		}
	}

	StoredCookie* cookie = &httpCookies[slot];
	cookie->used = true;
	strncpy(cookie->host, hostname, HOSTNAME_LEN);
	cookie->host[HOSTNAME_LEN - 1] = '\0';
	CopyCookieToken(cookie->path, MAX_COOKIE_PATH_LENGTH, pathStart, pathEnd);
	CopyCookieToken(cookie->name, MAX_COOKIE_NAME_LENGTH, cookieStart, equal);
	CopyCookieToken(cookie->value, MAX_COOKIE_VALUE_LENGTH, valueStart, valueEnd);

	if (App::config.networkStats)
	{
		App::LogNetworkStats("cookie-store slot=%d replaced=%d host=\"%.80s\" path=\"%.*s\" name=\"%.*s\" valueLen=%d",
			slot, replaced ? 1 : 0, hostname, pathLength, pathStart, nameLength, cookieStart, valueLength);
	}
}

bool HTTPRequest::AppendMatchingCookies(char* buffer, int bufferLength)
{
	buffer[0] = '\0';
	int numCookies = 0;
	bool truncated = false;

	for (int n = 0; n < MAX_HTTP_COOKIES; n++)
	{
		StoredCookie* cookie = &httpCookies[n];
		if (!cookie->used || stricmp(cookie->host, hostname))
		{
			continue;
		}
		if (!CookiePathMatches(path, cookie->path))
		{
			continue;
		}

		int needed = strlen(buffer) + strlen(cookie->name) + strlen(cookie->value) + 3;
		if (numCookies)
		{
			needed += 2;
		}
		if (needed >= bufferLength)
		{
			truncated = true;
			break;
		}
		if (numCookies)
		{
			strcat(buffer, "; ");
		}
		strcat(buffer, cookie->name);
		strcat(buffer, "=");
		strcat(buffer, cookie->value);
		numCookies++;
	}

	return truncated;
}

bool HTTPRequest::IsRedirectResponse() const
{
	return responseCode == RESPONSE_MOVED_PERMANENTLY ||
		responseCode == RESPONSE_MOVED_TEMPORARILY ||
		responseCode == RESPONSE_SEE_OTHER ||
		responseCode == RESPONSE_TEMPORARY_REDIRECTION ||
		responseCode == RESPONSE_PERMANENT_REDIRECT;
}

void HTTPRequest::ResetTimeOutTimer()
{
	timeout = clock() + responseTimeoutTicks;
}

void HTTPRequest::Open(RequestType type, char* inURL, HTTPOptions* options)
{
	url = inURL;
	requestType = type;
	requestOptions = options;
	Reset();

	if (strnicmp(url.url, "http://", 7) == 0) {

		char* hostnameStart = url.url + 7;

		// Scan ahead for another slash; if there is none then we
		// only have a server name and we should fetch the top
		// level directory.

		char* proxy = getenv("HTTP_PROXY");
		//const char* proxy = "127.0.0.1:8080";
		if (proxy == NULL) {

			char* pathStart = strchr(hostnameStart, '/');
			if (pathStart == NULL) {

				strncpy(hostname, hostnameStart, HOSTNAME_LEN);
				hostname[HOSTNAME_LEN - 1] = 0;

				path[0] = '/';
				path[1] = 0;

			}
			else {

				strncpy(hostname, hostnameStart, pathStart - hostnameStart);
				hostname[pathStart - hostnameStart] = '\0';
				hostname[HOSTNAME_LEN - 1] = 0;

				strncpy(path, pathStart, PATH_LEN);
				path[PATH_LEN - 1] = 0;

			}

		}
		else {

			strncpy(hostname, proxy, HOSTNAME_LEN);
			hostname[HOSTNAME_LEN - 1] = 0;

			strncpy(path, url.url, PATH_LEN);
			path[PATH_LEN - 1] = 0;

		}
		
		// If there is a # in the URL, remove from the path
		char* hashPathPtr = strstr(path, "#");
		if (hashPathPtr)
		{
			*hashPathPtr = '\0';
		}

		serverPort = 80;
		char* portStart = strchr(hostname, ':');

		if (portStart != NULL) {
			serverPort = atoi(portStart + 1);
			if (serverPort == 0) {
				MarkError(InvalidPort);
				return;
			}

			// Truncate hostname early
			*portStart = 0;
		}

		status = HTTPRequest::Connecting;
		internalStatus = QueuedDNSRequest;

		ResetTimeOutTimer();
	}
	else if (strnicmp(url.url, "https://", 8) == 0) {
		status = HTTPRequest::UnsupportedHTTPS;
	}
	else {
		// Need to specify a URL starting with http://
		MarkError(InvalidProtocol);
	}
}

size_t HTTPRequest::ReadData(char* buffer, size_t count)
{
	if (status == HTTPRequest::Downloading && sock && internalStatus == ReceiveContent)
	{
		if (usingChunkedTransfer && count > chunkSizeRemaining)
		{
			count = chunkSizeRemaining;
		}

		int16_t rc = sock->Receive((unsigned char*)buffer, (int)count);
		if (rc < 0)
		{
			MarkError(ContentReceiveError);
		}
		else if(rc > 0)
		{
			lastReceiveActivityTime = clock();
			ResetTimeOutTimer();

			int bytesRead = rc;
			bytesDownloaded += bytesRead;
			if (contentRemaining > 0)
			{
				contentRemaining -= bytesRead;
				if (contentRemaining <= 0)
				{
					if(requestOptions && requestOptions->keepAlive)
					{
						status = HTTPRequest::Finished;
					}
					else
					{
						Stop();
					}
					
					return (size_t)bytesRead;
				}
			}

			if (usingChunkedTransfer)
			{
				chunkSizeRemaining -= bytesRead;
				if (!chunkSizeRemaining)
				{
					internalStatus = ParseChunkHeaderLineBreak;
				}
			}

			return bytesRead;
		}
		else if (sock->IsClosed())
		{
			HandleClosedContentSocket();
		}
	}
	return 0;
}

void HTTPRequest::RefreshReceiveWindow()
{
	if (status == HTTPRequest::Downloading && sock && internalStatus == ReceiveContent)
	{
		sock->RefreshReceiveWindow();
	}
}

void HTTPRequest::HandleClosedContentSocket()
{
	if (usingChunkedTransfer || contentRemaining > 0)
	{
		MarkError(ContentReceiveError);
		return;
	}

	if (sock)
	{
		sock->Close();
	}
	status = HTTPRequest::Finished;
}

void HTTPRequest::Stop()
{
	if (sock)
	{
		sock->Close();
		Platform::network->DestroySocket(sock);
		sock = NULL;
	}
	status = HTTPRequest::Stopped;
}

void HTTPRequest::MarkError(InternalStatus statusError)
{
	status = HTTPRequest::Error;
	internalStatus = statusError;
}

void HTTPRequest::Update()
{
	if (status == HTTPRequest::Stopped)
	{
		return;
	}

	if ((status == HTTPRequest::Connecting || status == HTTPRequest::Downloading) && clock() > timeout)
	{
		MarkError(TimedOut);
		return;
	}

	if (SendPendingWrites())
	{
		return;
	}
	if (internalStatus == SendContent)
	{
		if (SendRequestContent())
		{
			return;
		}
		if (status != HTTPRequest::Error)
		{
			internalStatus = ReceiveHeaderResponse;
			ResetTimeOutTimer();
		}
		return;
	}

	switch (status)
	{
		case HTTPRequest::Connecting:
		{
			switch (internalStatus)
			{
				case QueuedDNSRequest:
				{
					int rc = Platform::network->ResolveAddress(hostname, hostAddr, true);
					if (rc > 0)
					{
						internalStatus = WaitingDNSResolve;
					}
					else if (rc == 0)
					{
						internalStatus = OpeningSocket;
					}
					else
					{
						MarkError(HostNameResolveError);
					}
				}
				break;
				case WaitingDNSResolve:
				{
					int8_t rc = Platform::network->ResolveAddress(hostname, hostAddr, false);
					if (rc == 0)
					{
						internalStatus = OpeningSocket;
					}
					else if (rc < 0)
					{
						MarkError(HostNameResolveError);
					}
				}
				break;
				case OpeningSocket:
				{
					sock = Platform::network->CreateSocket();
					if (!sock)
					{
						MarkError(SocketCreationError);
					}

					if (sock->Connect(hostAddr, serverPort))
					{
						MarkError(SocketCreationError);
						break;
					}
					internalStatus = ConnectingSocket;
					ResetTimeOutTimer();
				}
				break;
				case ConnectingSocket:
				{
					if (sock->IsConnectComplete())
					{
						internalStatus = SendHeaders;
						ResetTimeOutTimer();
						break;
					}
					else if (sock->IsClosed())
					{
						MarkError(SocketConnectionError);
						break;
					}
				}
				break;
				case SendHeaders:
				{
					switch (requestType)
					{
					case HTTPRequest::Post:
						WriteLine("POST %s HTTP/1.1", path);
						break;
					case HTTPRequest::Get:
						WriteLine("GET %s HTTP/1.1", path);
						break;
					}
					WriteLine("User-Agent: MicroWeb 2.1");
					if (serverPort != 80)
					{
						WriteLine("Host: %s:%u", hostname, (unsigned)serverPort);
					}
					else
					{
						WriteLine("Host: %s", hostname);
					}
					WriteLine("Accept-Encoding: identity");

					static char cookieHeader[MAX_COOKIE_HEADER_LENGTH];
					bool cookieHeaderTruncated = AppendMatchingCookies(cookieHeader, sizeof(cookieHeader));
					if (cookieHeader[0])
					{
						if (App::config.networkStats)
						{
							App::LogNetworkStats("cookie-send host=\"%.80s\" path=\"%.80s\" truncated=%d header=\"%.180s\"",
								hostname, path, cookieHeaderTruncated ? 1 : 0, cookieHeader);
						}
						WriteLine("Cookie: %s", cookieHeader);
					}
					else if (App::config.networkStats && cookieHeaderTruncated)
					{
						App::LogNetworkStats("cookie-send host=\"%.80s\" path=\"%.80s\" truncated=1 header=\"\"",
							hostname, path);
					}
			
					if(requestOptions && requestOptions->keepAlive)
					{
						WriteLine("Connection: keep-alive");
					}
					else
					{
						WriteLine("Connection: close");
					}
			
					if(requestOptions && requestOptions->headerParams)
					{
						WriteLine("%s", requestOptions->headerParams);
					}
			
					if(requestOptions && requestOptions->postContentType && requestOptions->contentData)
					{
						WriteLine("Content-Type: %s", requestOptions->postContentType);
						WriteLine("Content-Length: %d", strlen(requestOptions->contentData));
						WriteLine("");
					}
					else
					{
						WriteLine("");
					}
			
					if(status != HTTPRequest::Error)
					{
						contentSendPos = 0;
						if (requestOptions && requestOptions->contentData && requestOptions->contentData[0])
						{
							internalStatus = SendContent;
						}
						else
						{
							internalStatus = ReceiveHeaderResponse;
						}
					}
				}
				break;
				case ReceiveHeaderResponse:
				{
					if (ReadLine())
					{
						if ((strncmp(lineBuffer, "HTTP/1.0", 8) != 0) && (strncmp(lineBuffer, "HTTP/1.1", 8) != 0)) {
							MarkError(UnsupportedHTTPError);
							return;
						}

						// Skip past HTTP version number
						char* s = lineBuffer + 8;
						char* s2 = s;

						// Skip past whitespace
						while (*s) {
							if (*s != ' ' && *s != '\t') break;
							s++;
						}

						if ((s == s2) || (*s == 0) || !ParseHTTPStatusCode(s, responseCode)) {
							MarkError(MalformedHTTPVersionLineError);
							return;
						}

						//printf("Response code: %d", responseCode);
						//getchar();
						internalStatus = ReceiveHeaderContent;

						contentRemaining = -1;
						usingChunkedTransfer = false;
						contentType[0] = '\0';
					}
				}
				break;
				case ReceiveHeaderContent:
				{
					if (ReadLine())
					{
						if (lineBuffer[0] == '\0')
						{
							if (redirectLocation[0])
							{
								URL redirectedURL(redirectLocation);
								RequestType redirectedRequestType = redirectRequestType;
								HTTPOptions* redirectedOptions = redirectedRequestType == requestType ? requestOptions : NULL;
								Stop();
								Open(redirectedRequestType, redirectedURL.url, redirectedOptions);
							}
							else if (contentRemaining == 0)
							{
								// Received header with zero content
								MarkError(ContentReceiveError);
							}
							else
							{
								// Header has finished
								if (usingChunkedTransfer)
								{
									internalStatus = ParseChunkHeader;
								}
								else
								{
									status = Downloading;
									internalStatus = ReceiveContent;
								}
							}
							break;
						}
						else if (!strnicmp(lineBuffer, "Location:", 9))
						{
							if (IsRedirectResponse())
							{
								char* redirectedAddress = (char*)HeaderValue(lineBuffer);
								if (!redirectedAddress)
								{
									break;
								}
								if (!strnicmp(redirectedAddress, "https://", 8) && !strnicmp(url.url, "http://", 7))
								{
									// Check if the redirected address is http -> https
									if (rejectHTTPSRedirects || !strcmp(url.url + 7, redirectedAddress + 8))
									{
										url = redirectedAddress;
										status = HTTPRequest::UnsupportedHTTPS;
										break;
									}
									else
									{
										// Attempt to change this to http:// instead
										strcpy(redirectedAddress + 4, redirectedAddress + 5);
									}
								}

								URL redirectedURL(URL::GenerateFromRelative(url.url, redirectedAddress));
								strncpy(redirectLocation, redirectedURL.url, MAX_URL_LENGTH);
								redirectLocation[MAX_URL_LENGTH - 1] = '\0';
								redirectRequestType = requestType;
								if (responseCode == RESPONSE_SEE_OTHER ||
									((responseCode == RESPONSE_MOVED_PERMANENTLY || responseCode == RESPONSE_MOVED_TEMPORARILY) && requestType == HTTPRequest::Post))
								{
									redirectRequestType = HTTPRequest::Get;
								}
							}
						}
						else if (!strnicmp(lineBuffer, "Content-Length:", 15))
						{
							contentSize = contentRemaining = strtol(lineBuffer + 15, NULL, 10);
						}
						else if (!stricmp(lineBuffer, "Transfer-Encoding: chunked"))
						{
							usingChunkedTransfer = true;
						}
						else if (!strnicmp(lineBuffer, "Content-Type:", 13))
						{
							strncpy(contentType, lineBuffer + 14, MAX_CONTENT_TYPE_LENGTH);
						}
						else if (!strnicmp(lineBuffer, "Set-Cookie:", 11))
						{
							StoreCookie(lineBuffer + 11);
						}

						//printf("Header: %s  -- \n", lineBuffer);
						//getchar();
					}
				}
				break;
			}
		}
		break;

		case HTTPRequest::Downloading:
		{
		}
		break;
	}

	if (internalStatus == ParseChunkHeaderLineBreak)
	{
		if (ReadLine())
		{
			internalStatus = ParseChunkHeader;
		}
	}
	if (internalStatus == ParseChunkHeader)
	{
		if (ReadLine())
		{
			chunkSizeRemaining = strtol(lineBuffer, NULL, 16);

			if (chunkSizeRemaining)
			{
				status = Downloading;
				internalStatus = ReceiveContent;
			}
			else
			{
				status = Finished;
			}
		}
	}
}

bool HTTPRequest::ReadLine()
{
	bool allowBufferTruncation = true;

	if (!sock)
		return false;

	while (1)
	{
		int rc = sock->Receive((unsigned char*)lineBuffer + lineBufferSize, 1);
		if (rc == 0)
		{
			if (sock->IsClosed())
			{
				MarkError(ContentReceiveError);
			}
			// Need to wait for new packets to be received, defer
			return false;
		}
		else if (rc < 0)
		{
			printf("Receive error\n");
			MarkError(ContentReceiveError);
			return false;
		}
		lastReceiveActivityTime = clock();
		ResetTimeOutTimer();

		if (lineBufferSize >= LINE_BUFFER_SIZE)
		{
			// Line was too long
			lineBuffer[LINE_BUFFER_SIZE - 1] = '\0';
			MarkError(ContentReceiveError);
			return false;
		}

		if (lineBuffer[lineBufferSize] == '\n')
		{
			lineBuffer[lineBufferSize] = '\0';
			if (lineBufferSize >= 1)
			{
				if (lineBuffer[lineBufferSize - 1] == '\r')
				{
					lineBuffer[lineBufferSize - 1] = '\0';
				}
			}

			lineBufferSize = 0;
			return true;
		}

		if (lineBuffer[lineBufferSize] == '\0')
		{
			// Found terminated string
			lineBufferSize = 0;
			return true;
		}

		if (!allowBufferTruncation || lineBufferSize < LINE_BUFFER_SIZE - 1)
		{
			lineBufferSize++;
		}
	}
}

const char* HTTPRequest::GetStatusString()
{
	switch (status)
	{
	case HTTPRequest::Error:
		switch (internalStatus)
		{
		case InvalidPort:
			return "Invalid port";
		case InvalidProtocol:
			return "Invalid protocol";
		case SocketCreationError:
			return "Socket creation error";
		case SocketConnectionError:
			return "Socket connection error";
		case HeaderSendError:
			return "Error sending HTTP header";
		case ContentReceiveError:
			return "Error receiving HTTP content";
		case UnsupportedHTTPError:
			return "Unsupported HTTP version";
		case MalformedHTTPVersionLineError:
			return "Malformed HTTP version line";
		case WriteLineError:
			return "Error writing headers";
		case HostNameResolveError:
			return "Error resolving host name";
		case TimedOut:
			return "Connection timed out";
		}
		break;

	case HTTPRequest::Connecting:
		switch (internalStatus)
		{
		case QueuedDNSRequest:
		case WaitingDNSResolve:
			return "Resolving host name via DNS";
		case OpeningSocket:
			return "Connecting to server";
		case ConnectingSocket:
		case SendHeaders:
		case SendContent:
			return "Sending headers";
		case ReceiveHeaderResponse:
		case ReceiveHeaderContent:
			return "Receiving headers";
		case ReceiveContent:
			return "Receiving content";
		}
		break;

	case HTTPRequest::Stopped:
		return "Stopped";

	case HTTPRequest::Downloading:
		if (internalStatus == ReceiveContent)
		{
			return "Receiving content";
		}
		return "Downloading?";
	case HTTPRequest::Finished:
		return "Finished";
	case HTTPRequest::UnsupportedHTTPS:
		return "Unsupported HTTPS";
	default:
		break;
	}
	return "Unknown state";
}
