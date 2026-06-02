#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include "HTTP.h"
#include "App.h"

#define MAX_HTTP_COOKIES 8
#define MAX_COOKIE_NAME_LENGTH 32
#define MAX_COOKIE_VALUE_LENGTH 50
#define MAX_COOKIE_PATH_LENGTH 32
#define HTTP_ACTIVITY_DISPLAY_TICKS (CLOCKS_PER_SEC / 2)

struct StoredCookie
{
	bool used;
	char host[40];
	char path[MAX_COOKIE_PATH_LENGTH];
	char name[MAX_COOKIE_NAME_LENGTH];
	char value[MAX_COOKIE_VALUE_LENGTH];
};

static StoredCookie httpCookies[MAX_HTTP_COOKIES];
static int nextCookieSlot = 0;

static bool proxyConfigLoaded = false;
static char httpProxyConfig[HOSTNAME_LEN];
static char httpsProxyConfig[HOSTNAME_LEN];
static char cryptoProxyConfig[HOSTNAME_LEN];

static void CopyProxyConfig(char* dest, int destLength, const char* source)
{
	int n = 0;

	if (destLength <= 0)
	{
		return;
	}

	if (!source)
	{
		dest[0] = '\0';
		return;
	}

	while (n < destLength - 1 && source[n])
	{
		dest[n] = source[n];
		n++;
	}
	dest[n] = '\0';
}

static void EnsureProxyConfigLoaded()
{
	if (proxyConfigLoaded)
	{
		return;
	}

	CopyProxyConfig(httpProxyConfig, HOSTNAME_LEN, getenv("HTTP_PROXY"));
	CopyProxyConfig(httpsProxyConfig, HOSTNAME_LEN, getenv("HTTPS_PROXY"));
	CopyProxyConfig(cryptoProxyConfig, HOSTNAME_LEN, getenv("CRYPTO_PROXY"));
	proxyConfigLoaded = true;

	if (App::config.networkStats)
	{
		AppNetworkStatsLog("proxy-config http=%d https=%d crypto=%d",
			httpProxyConfig[0] ? 1 : 0,
			httpsProxyConfig[0] ? 1 : 0,
			cryptoProxyConfig[0] ? 1 : 0);
	}
}

static const char* GetHttpProxyConfig()
{
	EnsureProxyConfigLoaded();
	return httpProxyConfig[0] ? httpProxyConfig : NULL;
}

static const char* GetCryptoProxyConfig()
{
	EnsureProxyConfigLoaded();
	return cryptoProxyConfig[0] ? cryptoProxyConfig : NULL;
}

static const char* GetHttpsProxyConfig()
{
	EnsureProxyConfigLoaded();
	return httpsProxyConfig[0] ? httpsProxyConfig : NULL;
}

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
	while (*text)
	{
		if (*text == ':')
		{
			return SkipHeaderSpace(text + 1);
		}
		text++;
	}
	return NULL;
}

static char LowerHeaderChar(char ch)
{
	if (ch >= 'A' && ch <= 'Z')
	{
		return (char)(ch + ('a' - 'A'));
	}
	return ch;
}

static bool HeaderStartsWith(const char* text, const char* prefix)
{
	while (*prefix)
	{
		if (*text != *prefix)
		{
			return false;
		}
		text++;
		prefix++;
	}
	return true;
}

static bool HeaderStartsWithNoCase(const char* text, const char* prefix)
{
	while (*prefix)
	{
		if (LowerHeaderChar(*text) != LowerHeaderChar(*prefix))
		{
			return false;
		}
		text++;
		prefix++;
	}
	return true;
}

static bool HeaderEqualsNoCase(const char* text, const char* match)
{
	while (*text && *match)
	{
		if (LowerHeaderChar(*text) != LowerHeaderChar(*match))
		{
			return false;
		}
		text++;
		match++;
	}
	return *text == '\0' && *match == '\0';
}

static void HeaderCopyBounded(char* dest, int destLength, const char* source)
{
	int n = 0;
	if (destLength <= 0)
	{
		return;
	}
	while (n < destLength - 1 && source[n])
	{
		dest[n] = source[n];
		n++;
	}
	dest[n] = '\0';
}

static bool HeaderAppendChar(char* dest, int& pos, int limit, char ch)
{
	if (pos >= limit)
	{
		return false;
	}
	dest[pos++] = ch;
	return true;
}

static bool HeaderAppendText(char* dest, int& pos, int limit, const char* text)
{
	if (!text)
	{
		text = "";
	}
	while (*text)
	{
		if (!HeaderAppendChar(dest, pos, limit, *text++))
		{
			return false;
		}
	}
	return true;
}

static bool HeaderAppendUnsigned(char* dest, int& pos, int limit, unsigned long value)
{
	char digits[11];
	int count = 0;

	do
	{
		digits[count++] = (char)('0' + (value % 10));
		value /= 10;
	}
	while (value && count < (int)sizeof(digits));

	while (count > 0)
	{
		if (!HeaderAppendChar(dest, pos, limit, digits[--count]))
		{
			return false;
		}
	}
	return true;
}

static bool HeaderAppendSigned(char* dest, int& pos, int limit, long value)
{
	if (value < 0)
	{
		if (!HeaderAppendChar(dest, pos, limit, '-'))
		{
			return false;
		}
		value = -value;
	}
	return HeaderAppendUnsigned(dest, pos, limit, (unsigned long)value);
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

static void StripFragment(char* text)
{
	char* hashPathPtr = strchr(text, '#');
	if (hashPathPtr)
	{
		*hashPathPtr = '\0';
	}
}

static bool URLAppendBounded(URL& result, int& pos, char ch)
{
	if (pos >= MAX_URL_LENGTH - 1)
	{
		result.url[MAX_URL_LENGTH - 1] = '\0';
		return false;
	}

	result.url[pos++] = ch;
	result.url[pos] = '\0';
	return true;
}

static bool URLAppendTextBounded(URL& result, int& pos, const char* text)
{
	bool ok = true;
	while (*text)
	{
		if (!URLAppendBounded(result, pos, *text))
		{
			ok = false;
			break;
		}
		text++;
	}
	return ok;
}

static bool URLAppendRangeBounded(URL& result, int& pos, const char* start, const char* end)
{
	bool ok = true;
	while (start != end && *start)
	{
		if (!URLAppendBounded(result, pos, *start))
		{
			ok = false;
			break;
		}
		start++;
	}
	return ok;
}

static bool URLCopyCleanBounded(URL& result, const char* text)
{
	int pos = 0;
	result.url[0] = '\0';
	bool ok = URLAppendTextBounded(result, pos, text);
	result.CleanUp();
	return ok;
}

static bool GenerateRedirectURLBounded(URL& result, const char* baseURL, const char* relativeURL)
{
	int pos = 0;
	bool ok = true;
	result.url[0] = '\0';

	const char* protocolLocation = strstr(relativeURL, "://");
	if (protocolLocation)
	{
		const char* questionMarkLocation = strchr(relativeURL, '?');

		if (!questionMarkLocation || protocolLocation < questionMarkLocation)
		{
			return URLCopyCleanBounded(result, relativeURL);
		}
	}

	if (strstr(relativeURL, "//") == relativeURL)
	{
		ok = URLAppendTextBounded(result, pos, "http:");
		ok = URLAppendTextBounded(result, pos, relativeURL) && ok;
		result.CleanUp();
		return ok;
	}

	if (relativeURL[0] == '#')
	{
		ok = URLAppendTextBounded(result, pos, baseURL);

		char* existing = strchr(result.url, '#');
		if (existing)
		{
			*existing = '\0';
			pos = (int)strlen(result.url);
		}

		ok = URLAppendTextBounded(result, pos, relativeURL) && ok;
		result.CleanUp();
		return ok;
	}

	const char* baseQuestionMarkLocation = strchr(baseURL, '?');
	const char* lastSlashPos = NULL;

	if (baseQuestionMarkLocation)
	{
		lastSlashPos = strchr(baseURL, '/');

		while (lastSlashPos)
		{
			const char* slashPos = strchr(lastSlashPos + 1, '/');
			if (!slashPos)
			{
				break;
			}
			else if (slashPos < baseQuestionMarkLocation)
			{
				lastSlashPos = slashPos;
			}
			else break;
		}
	}
	else
	{
		const char* baseProtocolLocation = strstr(baseURL, "://");
		if (baseProtocolLocation)
		{
			lastSlashPos = strrchr(baseProtocolLocation + 3, '/');
		}
		else
		{
			lastSlashPos = strrchr(baseURL, '/');
		}
		if (!lastSlashPos)
		{
			lastSlashPos = baseURL + strlen(baseURL);
		}
	}

	if (*relativeURL == '/')
	{
		while (*relativeURL == '/')
		{
			relativeURL++;
		}

		const char* domainPos = strstr(baseURL, "://");
		if (domainPos)
		{
			domainPos += 3;
			const char* firstSlashPos = strchr(domainPos, '/');
			if (firstSlashPos)
			{
				lastSlashPos = firstSlashPos;
			}
		}
	}

	if (lastSlashPos)
	{
		ok = URLAppendRangeBounded(result, pos, baseURL, lastSlashPos);
		ok = URLAppendBounded(result, pos, '/') && ok;
		ok = URLAppendTextBounded(result, pos, relativeURL) && ok;
	}
	else
	{
		ok = URLAppendTextBounded(result, pos, "http://");
		ok = URLAppendTextBounded(result, pos, relativeURL) && ok;
	}

	result.CleanUp();
	return ok;
}

static bool CopyHostPort(char* outHost, int outHostLength, uint16_t& outPort, const char* source, uint16_t defaultPort)
{
	if (!source || !*source)
	{
		return false;
	}

	strncpy(outHost, source, outHostLength);
	outHost[outHostLength - 1] = '\0';

	outPort = defaultPort;

	char* portStart = strchr(outHost, ':');
	if (portStart)
	{
		outPort = (uint16_t)atoi(portStart + 1);
		if (outPort == 0)
		{
			return false;
		}
		*portStart = '\0';
	}

	return outHost[0] != '\0';
}


static bool IsDigitString(const char* text)
{
	if (!text || !*text)
	{
		return false;
	}

	while (*text)
	{
		if (!isdigit((unsigned char)*text))
		{
			return false;
		}
		text++;
	}

	return true;
}

static bool ParseIPv4Address(const char* host, unsigned char& a, unsigned char& b, unsigned char& c, unsigned char& d)
{
	if (!host || !*host)
	{
		return false;
	}

	unsigned int parts[4];
	const char* p = host;

	for (int n = 0; n < 4; n++)
	{
		if (!isdigit((unsigned char)*p))
		{
			return false;
		}

		unsigned int value = 0;
		int digits = 0;

		while (isdigit((unsigned char)*p))
		{
			value = value * 10 + (*p - '0');
			if (value > 255)
			{
				return false;
			}

			p++;
			digits++;

			if (digits > 3)
			{
				return false;
			}
		}

		parts[n] = value;

		if (n < 3)
		{
			if (*p != '.')
			{
				return false;
			}
			p++;
		}
	}

	if (*p != '\0')
	{
		return false;
	}

	a = (unsigned char)parts[0];
	b = (unsigned char)parts[1];
	c = (unsigned char)parts[2];
	d = (unsigned char)parts[3];
	return true;
}

static bool HostEndsWith(const char* host, const char* suffix)
{
	size_t hostLength = strlen(host);
	size_t suffixLength = strlen(suffix);

	if (hostLength < suffixLength)
	{
		return false;
	}

	return !stricmp(host + hostLength - suffixLength, suffix);
}

static bool IsLocalHostName(const char* host)
{
	if (!host || !*host)
	{
		return false;
	}

	if (!stricmp(host, "localhost"))
	{
		return true;
	}

	if (HostEndsWith(host, ".local") ||
		HostEndsWith(host, ".lan") ||
		HostEndsWith(host, ".home") ||
		HostEndsWith(host, ".internal"))
	{
		return true;
	}

	// Plain single-label names are usually local LAN hosts:
	// http://router/, http://dosbox/, http://nas/
	if (!strchr(host, '.'))
	{
		return true;
	}

	return false;
}

static bool IsLocalAddress(const char* host)
{
	unsigned char a, b, c, d;

	if (ParseIPv4Address(host, a, b, c, d))
	{
		// 127.0.0.0/8 loopback
		if (a == 127)
		{
			return true;
		}

		// 10.0.0.0/8 private
		if (a == 10)
		{
			return true;
		}

		// 172.16.0.0/12 private
		if (a == 172 && b >= 16 && b <= 31)
		{
			return true;
		}

		// 192.168.0.0/16 private
		if (a == 192 && b == 168)
		{
			return true;
		}

		// 169.254.0.0/16 link-local
		if (a == 169 && b == 254)
		{
			return true;
		}

		// 0.0.0.0 and current-network style addresses should not go to proxy.
		if (a == 0)
		{
			return true;
		}

		return false;
	}

	return IsLocalHostName(host);
}



HTTPRequest::HTTPRequest()
	: status(HTTPRequest::Stopped),
	  internalStatus(HTTPRequest::InvalidState),
	  sock(NULL),
	  requestOptions(NULL),
	  requestType(HTTPRequest::Get),
	  responseTimeoutTicks(HTTP_RESPONSE_TIMEOUT),
	  redirectCount(0),
	  headerRetryCount(0),
	  rejectHTTPSRedirects(false),
	  allowIdleFinish(false)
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

	hostname[0] = '\0';
	path[0] = '\0';
	requestPath[0] = '\0';
	connectHostname[0] = '\0';
	serverPort = 0;
	connectPort = 0;
	urlIsHTTPS = false;
	usingProxyRequest = false;
	usingCryptoProxy = false;
	 
}

void HTTPRequest::WriteLine(const char* fmt, ...)
{
	int pos = lineBufferSize;
	int limit = LINE_BUFFER_SIZE - 2;
	bool ok = true;
	va_list ap;

	va_start(ap, fmt);
	while (*fmt && ok)
	{
		if (*fmt != '%')
		{
			ok = HeaderAppendChar(lineBuffer, pos, limit, *fmt++);
			continue;
		}

		fmt++;
		bool longArg = false;
		if (*fmt == 'l')
		{
			longArg = true;
			fmt++;
		}

		switch (*fmt)
		{
		case 's':
			ok = HeaderAppendText(lineBuffer, pos, limit, va_arg(ap, const char*));
			break;

		case 'd':
			ok = HeaderAppendSigned(lineBuffer, pos, limit, longArg ? va_arg(ap, long) : va_arg(ap, int));
			break;

		case 'u':
			ok = HeaderAppendUnsigned(lineBuffer, pos, limit, longArg ? va_arg(ap, unsigned long) : va_arg(ap, unsigned int));
			break;

		case '%':
			ok = HeaderAppendChar(lineBuffer, pos, limit, '%');
			break;

		default:
			ok = HeaderAppendChar(lineBuffer, pos, limit, '%');
			if (*fmt)
			{
				ok = ok && HeaderAppendChar(lineBuffer, pos, limit, *fmt);
			}
			break;
		}

		if (*fmt)
		{
			fmt++;
		}
	}
	va_end(ap);

	if (ok &&
		HeaderAppendChar(lineBuffer, pos, LINE_BUFFER_SIZE, '\r') &&
		HeaderAppendChar(lineBuffer, pos, LINE_BUFFER_SIZE, '\n'))
	{
		if (lineBufferSendPos == -1)
		{
			lineBufferSendPos = 0;
		}
		lineBufferSize = pos;
		return;
	}

	MarkError(WriteLineError);
	lineBufferSendPos = -1;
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

void HTTPRequest::SetAllowIdleFinish(bool allow)
{
	allowIdleFinish = allow;
}


void HTTPRequest::LogCookieRejected(const char* reason, const char* headerValue)
{
	if (App::config.networkStats)
	{
		AppNetworkStatsLog("cookie-reject reason=%s host=\"%.80s\" path=\"%.80s\" header=\"%.120s\"",
			reason, hostname, requestPath, headerValue);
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
		AppNetworkStatsLog("cookie-store slot=%d replaced=%d host=\"%.80s\" path=\"%.*s\" name=\"%.*s\" valueLen=%d",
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
		if (!CookiePathMatches(requestPath, cookie->path))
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
	OpenInternal(type, inURL, options, false);
}

void HTTPRequest::OpenInternal(RequestType type, char* inURL, HTTPOptions* options, bool keepRedirectState)
{
	if (!keepRedirectState)
	{
		redirectCount = 0;
		headerRetryCount = 0;
	}

	url = inURL;
	requestType = type;
	requestOptions = options;
	Reset();

	char* hostnameStart = NULL;
	uint16_t defaultPort = 80;

	if (strnicmp(url.url, "http://", 7) == 0)
	{
		hostnameStart = url.url + 7;
		defaultPort = 80;
		urlIsHTTPS = false;
	}
	else if (strnicmp(url.url, "https://", 8) == 0)
	{
		hostnameStart = url.url + 8;
		defaultPort = 443;
		urlIsHTTPS = true;
	}
	else
	{
		MarkError(InvalidProtocol);
		return;
	}

	char* pathStart = strchr(hostnameStart, '/');
	if (pathStart == NULL)
	{
		strncpy(hostname, hostnameStart, HOSTNAME_LEN);
		hostname[HOSTNAME_LEN - 1] = '\0';

		requestPath[0] = '/';
		requestPath[1] = '\0';
	}
	else
	{
		int hostLength = (int)(pathStart - hostnameStart);
		if (hostLength >= HOSTNAME_LEN)
		{
			hostLength = HOSTNAME_LEN - 1;
		}

		strncpy(hostname, hostnameStart, hostLength);
		hostname[hostLength] = '\0';

		strncpy(requestPath, pathStart, PATH_LEN);
		requestPath[PATH_LEN - 1] = '\0';
	}

	StripFragment(requestPath);

	serverPort = defaultPort;
	char* portStart = strchr(hostname, ':');
	if (portStart != NULL)
	{
		serverPort = (uint16_t)atoi(portStart + 1);
		if (serverPort == 0)
		{
			MarkError(InvalidPort);
			return;
		}

		*portStart = '\0';
	}

	connectPort = serverPort;
	strncpy(connectHostname, hostname, HOSTNAME_LEN);
	connectHostname[HOSTNAME_LEN - 1] = '\0';

	usingProxyRequest = false;
	usingCryptoProxy = false;

	bool bypassProxy = IsLocalAddress(hostname);

	if (bypassProxy && App::config.networkStats)
	{
		AppNetworkStatsLog("proxy-bypass reason=local host=\"%.80s\" url=\"%.120s\"",
			hostname,
			url.url);
	}

	if (urlIsHTTPS)
	{
		const char* httpsProxy = bypassProxy ? NULL : GetHttpsProxyConfig();
		const char* cryptoProxy = GetCryptoProxyConfig();

		if (httpsProxy && *httpsProxy)
		{
			if (!CopyHostPort(connectHostname, HOSTNAME_LEN, connectPort, httpsProxy, 8080))
			{
				MarkError(InvalidPort);
				return;
			}

			usingProxyRequest = true;
			usingCryptoProxy = false;

			strncpy(path, url.url, PATH_LEN);
			path[PATH_LEN - 1] = '\0';
			StripFragment(path);
		}
		else if (!bypassProxy && cryptoProxy && *cryptoProxy)
		{
			if (App::config.networkStats)
			{
				AppNetworkStatsLog("https-crypto-proxy url=\"%.120s\"",
					url.url);
			}

			if (!CopyHostPort(connectHostname, HOSTNAME_LEN, connectPort, cryptoProxy, 8765))
			{
				MarkError(InvalidPort);
				return;
			}

			usingProxyRequest = true;
			usingCryptoProxy = true;

			strncpy(path, url.url, PATH_LEN);
			path[PATH_LEN - 1] = '\0';
			StripFragment(path);
		}
		else
		{
			status = HTTPRequest::UnsupportedHTTPS;
			return;
		}
	}
	else
	{
		const char* httpProxy = bypassProxy ? NULL : GetHttpProxyConfig();

		if (httpProxy && *httpProxy)
		{
			if (!CopyHostPort(connectHostname, HOSTNAME_LEN, connectPort, httpProxy, 8080))
			{
				MarkError(InvalidPort);
				return;
			}

			usingProxyRequest = true;

			strncpy(path, url.url, PATH_LEN);
			path[PATH_LEN - 1] = '\0';
			StripFragment(path);
		}
		else
		{
			strncpy(path, requestPath, PATH_LEN);
			path[PATH_LEN - 1] = '\0';
		}
	}

	status = HTTPRequest::Connecting;
	internalStatus = QueuedDNSRequest;

	ResetTimeOutTimer();

	if (App::config.networkStats)
	{
		AppNetworkStatsLog("http-open url=\"%.120s\" host=\"%.80s\" port=%u connect=\"%.80s\" connectPort=%u proxy=%d crypto=%d path=\"%.120s\" requestPath=\"%.120s\"",
			url.url,
			hostname,
			(unsigned)serverPort,
			connectHostname,
			(unsigned)connectPort,
			usingProxyRequest ? 1 : 0,
			usingCryptoProxy ? 1 : 0,
			path,
			requestPath);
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

void HTTPRequest::CloseSocket()
{
	if (sock)
	{
		Platform::network->DestroySocket(sock);
		sock = NULL;
	}
}

void HTTPRequest::Stop()
{
	CloseSocket();
	status = HTTPRequest::Stopped;
}

void HTTPRequest::MarkError(InternalStatus statusError)
{
	CloseSocket();
	lineBufferSize = 0;
	lineBufferSendPos = -1;
	contentSendPos = 0;
	status = HTTPRequest::Error;
	internalStatus = statusError;
}

void HTTPRequest::Update()
{
	if (status == HTTPRequest::Stopped)
	{
		return;
	}

	if (status == HTTPRequest::Error ||
		status == HTTPRequest::Finished ||
		status == HTTPRequest::UnsupportedHTTPS)
	{
		return;
	}

	if ((status == HTTPRequest::Connecting || status == HTTPRequest::Downloading) && clock() > timeout)
	{
		if (App::config.networkStats)
		{
			AppNetworkStatsLog("http-timeout status=%d internal=%d url=\"%.120s\" connect=\"%.80s:%u\" proxy=%d crypto=%d",
				(int)status,
				(int)internalStatus,
				url.url,
				connectHostname,
				(unsigned)connectPort,
				usingProxyRequest ? 1 : 0,
				usingCryptoProxy ? 1 : 0);
		}

		MarkError(TimedOut);
		return;
	}

	if (status == HTTPRequest::Connecting &&
		internalStatus == ReceiveHeaderResponse &&
		requestType == HTTPRequest::Get &&
		headerRetryCount < MAX_HTTP_HEADER_RETRIES &&
		lastSendActivityTime &&
		!lastReceiveActivityTime &&
		clock() - lastSendActivityTime > HTTP_HEADER_STALL_RETRY_SECONDS * CLOCKS_PER_SEC)
	{
		HeaderCopyBounded(redirectLocation, MAX_URL_LENGTH, url.url);
		headerRetryCount++;

		if (App::config.networkStats)
		{
			AppNetworkStatsLog("header-stall-retry count=%d url=\"%.120s\" ticks=%ld",
				headerRetryCount,
				redirectLocation,
				(long)(clock() - lastSendActivityTime));
		}

		Stop();
		OpenInternal(requestType, redirectLocation, requestOptions, true);
		return;
	}

	// Some HTTP/1.0-ish servers and proxies do not send Content-Length and
// do not reliably close the TCP socket in a way that mTCP notices quickly.
//
// This is deliberately conservative:
// - only if explicitly allowed;
// - only for unknown-length non-chunked body;
// - only after at least 1024 bytes were received;
// - longer idle limits to avoid treating a temporary network pause as EOF.
if (allowIdleFinish &&
	status == HTTPRequest::Downloading &&
	internalStatus == ReceiveContent &&
	contentRemaining < 0 &&
	!usingChunkedTransfer &&
	bytesDownloaded >= 1024 &&
	lastReceiveActivityTime)
{
	clock_t idleLimit;

	if (usingCryptoProxy)
	{
		idleLimit = 8 * CLOCKS_PER_SEC;
	}
	else if (usingProxyRequest)
	{
		idleLimit = 6 * CLOCKS_PER_SEC;
	}
	else
	{
		idleLimit = 10 * CLOCKS_PER_SEC;
	}

	clock_t idleTicks = clock() - lastReceiveActivityTime;

	if (idleTicks > idleLimit)
	{
		if (App::config.networkStats)
		{
			AppNetworkStatsLog("content-idle-finish url=\"%.120s\" bytes=%ld proxy=%d crypto=%d idleTicks=%ld idleLimit=%ld",
				url.url,
				bytesDownloaded,
				usingProxyRequest ? 1 : 0,
				usingCryptoProxy ? 1 : 0,
				(long)idleTicks,
				(long)idleLimit);
		}

		if (sock)
		{
			sock->Close();
		}

		status = HTTPRequest::Finished;
		return;
	}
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
					int rc = Platform::network->ResolveAddress(connectHostname, hostAddr, true);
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
					int8_t rc = Platform::network->ResolveAddress(connectHostname, hostAddr, false);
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
						break;
					}

					if (sock->Connect(hostAddr, connectPort))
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
					const char* httpVersion = "HTTP/1.1";

					if (App::config.networkStats)
					{
						AppNetworkStatsLog("http-request method=%s target=\"%.180s\" version=%s host=\"%.80s\" connect=\"%.80s:%u\" proxy=%d crypto=%d",
							requestType == HTTPRequest::Post ? "POST" : "GET",
							path,
							httpVersion,
							hostname,
							connectHostname,
							(unsigned)connectPort,
							usingProxyRequest ? 1 : 0,
							usingCryptoProxy ? 1 : 0);
					}

					switch (requestType)
					{
					case HTTPRequest::Post:
						WriteLine("POST %s %s", path, httpVersion);
						break;

					case HTTPRequest::Get:
						WriteLine("GET %s %s", path, httpVersion);
						break;
					}

					WriteLine("User-Agent: MicroWeb-X");

					if ((urlIsHTTPS && serverPort != 443) || (!urlIsHTTPS && serverPort != 80))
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
							AppNetworkStatsLog("cookie-send host=\"%.80s\" path=\"%.80s\" truncated=%d header=\"%.180s\"",
								hostname,
								requestPath,
								cookieHeaderTruncated ? 1 : 0,
								cookieHeader);
						}
						WriteLine("Cookie: %s", cookieHeader);
					}
					else if (App::config.networkStats && cookieHeaderTruncated)
					{
						AppNetworkStatsLog("cookie-send host=\"%.80s\" path=\"%.80s\" truncated=1 header=\"\"",
							hostname,
							requestPath);
					}

					if (requestOptions && requestOptions->keepAlive && !usingProxyRequest)
					{
						WriteLine("Connection: keep-alive");
					}
					else
					{
						WriteLine("Connection: close");
					}

					if (usingProxyRequest)
					{
						WriteLine("Proxy-Connection: close");
					}

					if (requestOptions && requestOptions->headerParams)
					{
						WriteLine("%s", requestOptions->headerParams);
					}

					if (requestOptions && requestOptions->postContentType && requestOptions->contentData)
					{
						WriteLine("Content-Type: %s", requestOptions->postContentType);
						WriteLine("Content-Length: %d", strlen(requestOptions->contentData));
						WriteLine("");
					}
					else
					{
						WriteLine("");
					}

					if (status != HTTPRequest::Error)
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
						if (App::config.networkStats)
						{
							AppNetworkStatsLog("http-status line=\"%.180s\" url=\"%.120s\"",
								lineBuffer,
								url.url);
						}

						if (!HeaderStartsWith(lineBuffer, "HTTP/1.0") &&
							!HeaderStartsWith(lineBuffer, "HTTP/1.1"))
						{
							MarkError(UnsupportedHTTPError);
							return;
						}

						char* s = lineBuffer + 8;
						char* s2 = s;

						while (*s)
						{
							if (*s != ' ' && *s != '\t')
							{
								break;
							}
							s++;
						}

						if ((s == s2) || (*s == 0) || !ParseHTTPStatusCode(s, responseCode))
						{
							MarkError(MalformedHTTPVersionLineError);
							return;
						}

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
								RequestType redirectedRequestType = redirectRequestType;
								HTTPOptions* redirectedOptions = redirectedRequestType == requestType ? requestOptions : NULL;

								if (redirectCount >= MAX_HTTP_REDIRECTS)
								{
									if (App::config.networkStats)
									{
										AppNetworkStatsLog("redirect-limit count=%d code=%d from=\"%.120s\" to=\"%.120s\"",
											redirectCount,
											responseCode,
											url.url,
											redirectLocation);
									}
									MarkError(TooManyRedirects);
									break;
								}

								redirectCount++;
								Stop();
								OpenInternal(redirectedRequestType, redirectLocation, redirectedOptions, true);
							}
							else if (contentRemaining == 0)
							{
								MarkError(ContentReceiveError);
							}
							else
							{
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
						else if (HeaderStartsWithNoCase(lineBuffer, "Location:"))
						{
							if (IsRedirectResponse())
							{
								char* redirectedAddress = (char*)HeaderValue(lineBuffer);
								if (!redirectedAddress)
								{
									break;
								}

								URL redirectedURL;
								bool redirectURLComplete = GenerateRedirectURLBounded(redirectedURL, url.url, redirectedAddress);

								if (HeaderStartsWithNoCase(redirectedAddress, "https://"))
								{
									const char* httpsProxy = GetHttpsProxyConfig();
									const char* cryptoProxy = GetCryptoProxyConfig();
									if (rejectHTTPSRedirects ||
										((!httpsProxy || !*httpsProxy) && (!cryptoProxy || !*cryptoProxy)))
									{
										if (App::config.networkStats)
										{
											AppNetworkStatsLog("redirect code=%d from=\"%.120s\" to=\"%.120s\" method=%s truncated=%d unsupported=https",
												responseCode,
												url.url,
												redirectedURL.url,
												requestType == HTTPRequest::Post ? "POST" : "GET",
												redirectURLComplete ? 0 : 1);
										}
										url = redirectedURL.url;
										status = HTTPRequest::UnsupportedHTTPS;
										break;
									}
								}

								if (!redirectURLComplete)
								{
									if (App::config.networkStats)
									{
										AppNetworkStatsLog("redirect code=%d from=\"%.120s\" to=\"%.120s\" method=%s truncated=1",
											responseCode,
											url.url,
											redirectedURL.url,
											requestType == HTTPRequest::Post ? "POST" : "GET");
									}
									MarkError(RedirectURLTooLong);
									break;
								}

								HeaderCopyBounded(redirectLocation, MAX_URL_LENGTH, redirectedURL.url);

								redirectRequestType = requestType;

								if (responseCode == RESPONSE_SEE_OTHER ||
									((responseCode == RESPONSE_MOVED_PERMANENTLY ||
									  responseCode == RESPONSE_MOVED_TEMPORARILY) &&
									 requestType == HTTPRequest::Post))
								{
									redirectRequestType = HTTPRequest::Get;
								}

								if (App::config.networkStats)
								{
									AppNetworkStatsLog("redirect code=%d from=\"%.120s\" to=\"%.120s\" method=%s nextMethod=%s truncated=0",
										responseCode,
										url.url,
										redirectLocation,
										requestType == HTTPRequest::Post ? "POST" : "GET",
										redirectRequestType == HTTPRequest::Post ? "POST" : "GET");
								}
							}
						}
						else if (HeaderStartsWithNoCase(lineBuffer, "Content-Length:"))
						{
							contentSize = contentRemaining = strtol(lineBuffer + 15, NULL, 10);
						}
						else if (HeaderStartsWithNoCase(lineBuffer, "Transfer-Encoding:") &&
							HeaderEqualsNoCase(HeaderValue(lineBuffer), "chunked"))
						{
							usingChunkedTransfer = true;
						}
						else if (HeaderStartsWithNoCase(lineBuffer, "Content-Type:"))
						{
							HeaderCopyBounded(contentType, MAX_CONTENT_TYPE_LENGTH, HeaderValue(lineBuffer));
						}
						else if (HeaderStartsWithNoCase(lineBuffer, "Set-Cookie:"))
						{
							StoreCookie(lineBuffer + 11);
						}
					}
				}
				break;

				default:
					break;
			}
		}
		break;

		case HTTPRequest::Downloading:
		{
		}
		break;

		default:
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
		case TooManyRedirects:
			return "Too many redirects";
		case RedirectURLTooLong:
			return "Redirect URL too long";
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
