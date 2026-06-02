#include "Status.h"
#include <stdio.h>
#include <string.h>
#include "../Memory/Memory.h"
#include "../DataPack.h"
#include "../App.h"
#include "../Interface.h"
#include "../Draw/Surface.h"

#define NETWORK_STATUS_CHARS 12

static void FormatStatusByteValue(char* value, int valueSize, const char*& unit, long bytes)
{
	if (bytes < 0)
	{
		bytes = 0;
	}
	if (bytes < 1000L)
	{
		snprintf(value, valueSize, "%6ld", bytes);
		unit = "b";
	}
	else
	{
		long divisor = 1000L;
		unit = "Kb";
		if (bytes >= 1000000L)
		{
			divisor = 1000000L;
			unit = "Mb";
		}

		long whole = bytes / divisor;
		long fraction = ((bytes % divisor) * 100L) / divisor;
		if (whole > 999L)
		{
			whole = 999L;
			fraction = 99L;
		}
		snprintf(value, valueSize, "%3ld.%02ld", whole, fraction);
	}
}

static void FormatNetworkStatus(char* buffer, int bufferSize)
{
	long bytesReceived = 0;
	bool sending = false;
	bool receiving = false;
	char value[8];
	const char* unit;

	App::Get().GetNetworkStatusBarInfo(bytesReceived, sending, receiving);
	FormatStatusByteValue(value, sizeof(value), unit, bytesReceived);
	snprintf(buffer, bufferSize, "%c%c %s %-2s", sending ? 'S' : ' ', receiving ? 'R' : ' ', value, unit);
}

static int GetNetworkStatusSlotWidth(Font* font, FontStyle::Type style)
{
	const char* glyphs = "SR0123456789.KbM ";
	int width = 0;
	while (*glyphs)
	{
		int glyphWidth = font->GetGlyphWidth(*glyphs, style);
		if (glyphWidth > width)
		{
			width = glyphWidth;
		}
		glyphs++;
	}
	return width + 1;
}

static int GetNetworkStatusWidth(Font* font, FontStyle::Type style)
{
	return GetNetworkStatusSlotWidth(font, style) * NETWORK_STATUS_CHARS;
}

static void DrawNetworkStatus(DrawContext& context, Font* font, const char* status, int x, int y, uint8_t colour, FontStyle::Type style)
{
	int slotWidth = GetNetworkStatusSlotWidth(font, style);
	char text[2];
	text[1] = '\0';

	for (int n = 0; n < NETWORK_STATUS_CHARS && status[n]; n++)
	{
		if (status[n] == ' ')
		{
			continue;
		}
		text[0] = status[n];
		context.surface->DrawString(context, font, text, x + n * slotWidth, y, colour, style);
	}
}

StatusBarNode::Data* StatusBarNode::Construct(Allocator& allocator)
{
	StatusBarNode::Data* data = allocator.Alloc<StatusBarNode::Data>();
	if (data)
	{
		FormatNetworkStatus(data->networkStatus, sizeof(data->networkStatus));
	}
	return data;
}

void StatusBarNode::Draw(DrawContext& context, Node* node)
{
	StatusBarNode::Data* data = static_cast<StatusBarNode::Data*>(node);
	if (node->anchor.y >= Platform::video->screenHeight || node->anchor.y + node->size.y <= 0)
	{
		return;
	}

	Font* font = node->GetStyleFont();
	uint8_t textColour = Platform::video->colourScheme.textColour;
	uint8_t clearColour = Platform::video->colourScheme.pageColour;
	context.surface->HLine(context, node->anchor.x, node->anchor.y, node->size.x, textColour);
	context.surface->FillRect(context, node->anchor.x, node->anchor.y + 1, node->size.x, node->size.y - 1, clearColour);

	const char* message = data->messages[1].HasMessage() ? data->messages[1].message : data->messages[0].message;
	context.surface->DrawString(context, font, message, node->anchor.x + 1, node->anchor.y + 1, textColour, node->GetStyle().fontStyle);

	FontStyle::Type fontStyle = node->GetStyle().fontStyle;
	int statusWidth = GetNetworkStatusWidth(font, fontStyle);
	int statusX = node->anchor.x + node->size.x - statusWidth - 1;
	if (statusX < node->anchor.x + 1)
	{
		statusX = node->anchor.x + 1;
	}
	context.surface->FillRect(context, statusX - 1, node->anchor.y + 1, node->anchor.x + node->size.x - statusX + 1, node->size.y - 1, clearColour);
	DrawNetworkStatus(context, font, data->networkStatus, statusX, node->anchor.y + 1, textColour, fontStyle);
}

void StatusBarNode::SetStatus(Node* node, const char* message, StatusType type)
{
	StatusBarNode::Data* data = static_cast<StatusBarNode::Data*>(node);

	if (message)
	{
		if (strncmp(message, data->messages[type].message, MAX_STATUS_BAR_MESSAGE_LENGTH))
		{
			strncpy(data->messages[type].message, message, MAX_STATUS_BAR_MESSAGE_LENGTH);
			data->messages[type].message[STATUS_MESSAGE_BUFFER_SIZE - 1] = '\0';
			node->Redraw();
		}
	}
	else
	{
		if (data->messages[type].HasMessage())
		{
			data->messages[type].Clear();
			node->Redraw();
		}
	}
}

void StatusBarNode::UpdateNetworkStatus(Node* node)
{
	StatusBarNode::Data* data = static_cast<StatusBarNode::Data*>(node);
	char status[20];
	FormatNetworkStatus(status, sizeof(status));
	if (strncmp(status, data->networkStatus, sizeof(data->networkStatus)))
	{
		strncpy(data->networkStatus, status, sizeof(data->networkStatus));
		data->networkStatus[sizeof(data->networkStatus) - 1] = '\0';
		if (node->anchor.y < Platform::video->screenHeight && node->anchor.y + node->size.y > 0)
		{
			node->Redraw();
		}
	}
}
