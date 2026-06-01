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

#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include "Platform.h"
#include "Page.h"
#include "App.h"
#include "Image/Image.h"
#include "Nodes/Section.h"
#include "Nodes/Text.h"
#include "Nodes/Form.h"
#include "Nodes/ImgNode.h"
#include "Nodes/StyNode.h"
#include "Nodes/Select.h"
#include "Nodes/LinkNode.h"
#if defined(_WIN32) || defined(WIN32) || defined(MW_DEBUG_TREE_LOG)
#include "Nodes/Table.h"
#endif
#include "Draw/Surface.h"
#include "Memory/Memory.h"
#include "Memory/MemoryLog.h"

#define TOP_MARGIN_PADDING 1

// Keep this out of URL.h so Open Watcom does not duplicate it in every module.
void URL::EscapeRequestWhitespace()
{
	char* ptr = url;
	while (ptr = strchr(ptr, ' '))
	{
		if (strlen(url) + 2 >= MAX_URL_LENGTH)
		{
			*ptr = '\0';
			return;
		}

		memmove(ptr + 3, ptr + 1, strlen(ptr + 1) + 1);
		*ptr++ = '%';
		*ptr++ = '2';
		*ptr++ = '0';
	}
}

static const char* GetURLHostStart(const char* url)
{
	const char* host = strstr(url, "://");
	return host ? host + 3 : url;
}

static const char* GetURLHostEnd(const char* host)
{
	const char* end = host;
	while (*end && *end != '/' && *end != '?' && *end != '#')
	{
		end++;
	}
	return end;
}

static bool HostsMatch(const char* a, const char* b)
{
	const char* hostA = GetURLHostStart(a);
	const char* hostB = GetURLHostStart(b);
	const char* endA = GetURLHostEnd(hostA);
	const char* endB = GetURLHostEnd(hostB);
	if (endA - hostA != endB - hostB)
	{
		return false;
	}
	while (hostA < endA)
	{
		if (URL::LowerURLChar(*hostA++) != URL::LowerURLChar(*hostB++))
		{
			return false;
		}
	}
	return true;
}

static bool IsSameHostImage(Node* node, const char* pageURL)
{
	if (!node || node->type != Node::Image)
	{
		return false;
	}
	ImageNode::Data* imageData = static_cast<ImageNode::Data*>(node);
	if (!imageData->source)
	{
		return false;
	}
	const URL& imageURL = URL::GenerateFromRelative(pageURL, imageData->source);
	return HostsMatch(pageURL, imageURL.url);
}

Page::Page(App& inApp) : app(inApp), layout(*this)
{
}

void Page::Reset()
{
	MemoryDebugLog("BOOT page reset internals begin");
	pageWidth = app.ui.windowRect.width;
	pageHeight = 0;
	pendingVerticalPadding = 0;
	textBufferSize = 0;
	leftMarginPadding = 1;
	cursorX = leftMarginPadding;
	cursorY = TOP_MARGIN_PADDING;
	colourScheme = Platform::video->colourScheme;

	MemoryDebugLog("BOOT page reset page allocator reset begin");
	MemoryManager::pageAllocator.Reset();
	MemoryDebugLog("BOOT page reset page allocator reset done");
	MemoryDebugLog("BOOT page reset block allocator reset begin");
	MemoryManager::pageBlockAllocator.Reset();
	MemoryDebugLog("BOOT page reset block allocator reset done");

	MemoryDebugLog("BOOT page reset root construct begin");
	rootNode = SectionElement::Construct(MemoryManager::pageAllocator, SectionElement::Document);
	MemoryDebugLog("BOOT page reset root construct done root=%p", rootNode);
	if (!rootNode)
	{
		MemoryDebugLog("BOOT page reset root construct failed err=%u",
			(unsigned)MemoryManager::pageAllocator.GetError());
		app.ui.SetStatusMessage("Out of memory loading page", StatusBarNode::GeneralStatus);
		layout.Reset();
		return;
	}

	ElementStyle rootStyle;
	rootStyle.alignment = ElementAlignment::Left;
	rootStyle.fontSize = 1;
	rootStyle.fontStyle = FontStyle::Regular;
	rootStyle.fontColour = colourScheme.textColour;
	MemoryDebugLog("BOOT page reset root setstyle begin");
	rootNode->SetStyle(rootStyle);
	MemoryDebugLog("BOOT page reset root setstyle done");

	MemoryDebugLog("BOOT page reset layout reset begin");
	layout.Reset();
	MemoryDebugLog("BOOT page reset layout reset done");
	MemoryDebugLog("BOOT page reset internals done");
}

void Page::SetTitle(const char* inTitle)
{
	app.ui.SetTitle(inTitle);
}

#if defined(_WIN32) || defined(WIN32) || defined(MW_DEBUG_TREE_LOG)

static const char* nodeTypeNames[] =
{
	"Section",
	"Text",
	"SubText",
	"Image",
	"Break",
	"Style",
	"Link",
	"Block",
	"Button",
	"TextField",
	"Form",
	"StatusBar",
	"ScrollBar",
	"Table",
	"TableRow",
	"TableCell",
	"Select",
	"Option",
	"List",
	"ListItem",
	"CheckBox"
};

struct NodeGraphStats
{
	int nodeTypeCounts[Node::NumNodeTypes];
	int totalCount;
	int leafCount;
	int maxDepth;
	int textNodes;
	long textChars;
	int adjacentTextSiblings;
	int styleSingleChild;
	int styleSingleText;
	int styleSingleLink;
	int linkSingleChild;
	int linkSingleText;
	int tableCellLinkText;
	int breakInTableCell;
	int tableCount;
	int tableGridCount;
	int tableRows;
	int tableColumns;
	long tableGridBytes;
	long tableColumnBytes;
	int maxTableRows;
	int maxTableColumns;

	void Clear()
	{
		memset(this, 0, sizeof(*this));
	}
};

static Node* GetOnlyChild(Node* node)
{
	if (!node || !node->firstChild)
	{
		return nullptr;
	}

	Node* child = node->firstChild.Get();
	return child->next ? nullptr : child;
}

static void CollectNodeGraphStats(Node* node, int depth, NodeGraphStats& stats)
{
	if (!node)
	{
		return;
	}

	stats.nodeTypeCounts[node->type]++;
	stats.totalCount++;
	if (depth > stats.maxDepth)
	{
		stats.maxDepth = depth;
	}
	if (!node->firstChild)
	{
		stats.leafCount++;
	}

	Node* onlyChild = GetOnlyChild(node);

	switch (node->type)
	{
	case Node::Text:
	{
		TextElement::Data* data = static_cast<TextElement::Data*>(node);
		stats.textNodes++;
		if (data->text.IsAllocated())
		{
			const char* text = data->text.GetDebug<char*>(__FILE__, __LINE__);
			if (text)
			{
				stats.textChars += (long)strlen(text);
			}
		}
	}
	break;
	case Node::Style:
		if (onlyChild)
		{
			stats.styleSingleChild++;
			if (onlyChild->type == Node::Text)
			{
				stats.styleSingleText++;
			}
			else if (onlyChild->type == Node::Link)
			{
				stats.styleSingleLink++;
			}
		}
		break;
	case Node::Link:
		if (onlyChild)
		{
			stats.linkSingleChild++;
			if (onlyChild->type == Node::Text)
			{
				stats.linkSingleText++;
			}
		}
		break;
	case Node::Break:
		if (node->parent && node->parent->type == Node::TableCell)
		{
			stats.breakInTableCell++;
		}
		break;
	case Node::Table:
	{
		TableNode::Data* data = static_cast<TableNode::Data*>(node);
		stats.tableCount++;
		stats.tableRows += data->numRows;
		stats.tableColumns += data->numColumns;
		if (data->numRows > stats.maxTableRows)
		{
			stats.maxTableRows = data->numRows;
		}
		if (data->numColumns > stats.maxTableColumns)
		{
			stats.maxTableColumns = data->numColumns;
		}
		if (data->cells && data->numRows > 0 && data->numColumns > 0)
		{
			stats.tableGridCount++;
			stats.tableGridBytes += (long)data->numRows * (long)data->numColumns * (long)sizeof(TableCellNode::Data*);
		}
		if (data->columns && data->numColumns > 0)
		{
			stats.tableColumnBytes += (long)data->numColumns * (long)sizeof(TableNode::Data::ColumnInfo);
		}
	}
	break;
	default:
		break;
	}

	Node* previousChild = nullptr;
	for (Node* child = node->firstChild.Get(); child; child = child->next.Get())
	{
		if (previousChild && previousChild->type == Node::Text && child->type == Node::Text)
		{
			stats.adjacentTextSiblings++;
		}
		if (node->type == Node::TableCell && child->type == Node::Link)
		{
			Node* linkChild = GetOnlyChild(child);
			if (linkChild && linkChild->type == Node::Text)
			{
				stats.tableCellLinkText++;
			}
		}

		CollectNodeGraphStats(child, depth + 1, stats);
		previousChild = child;
	}
}

static void PrintNodeGraphStats(const NodeGraphStats& stats)
{
	printf("\n--- Tree summary ---\n");
	printf("nodes total=%d leaves=%d maxDepth=%d\n", stats.totalCount, stats.leafCount, stats.maxDepth);
	printf("text nodes=%d chars=%ld avg=%ld adjacentTextSiblings=%d\n",
		stats.textNodes,
		stats.textChars,
		stats.textNodes ? stats.textChars / stats.textNodes : 0,
		stats.adjacentTextSiblings);
	printf("patterns styleSingleChild=%d styleSingleText=%d styleSingleLink=%d linkSingleChild=%d linkSingleText=%d tableCellLinkText=%d breakInTableCell=%d\n",
		stats.styleSingleChild,
		stats.styleSingleText,
		stats.styleSingleLink,
		stats.linkSingleChild,
		stats.linkSingleText,
		stats.tableCellLinkText,
		stats.breakInTableCell);
	printf("tables count=%d rows=%d columns=%d maxRows=%d maxColumns=%d gridCount=%d gridBytes=%ld columnBytes=%ld\n",
		stats.tableCount,
		stats.tableRows,
		stats.tableColumns,
		stats.maxTableRows,
		stats.maxTableColumns,
		stats.tableGridCount,
		stats.tableGridBytes,
		stats.tableColumnBytes);

	for (int n = 0; n < Node::NumNodeTypes; n++)
	{
		if (stats.nodeTypeCounts[n])
		{
			printf("type %s=%d\n", nodeTypeNames[n], stats.nodeTypeCounts[n]);
		}
	}
	printf("--- End tree summary ---\n");
}

#endif

void Page::DebugDumpNodeGraph()
{
#if defined(_WIN32) || defined(WIN32) || defined(MW_DEBUG_TREE_LOG)
	Node* root = GetRootNode();
	if (!root)
	{
		printf("<null page root>\n");
		return;
	}

	DebugDumpNodeGraph(root);

	NodeGraphStats stats;
	stats.Clear();
	CollectNodeGraphStats(root, 0, stats);
	PrintNodeGraphStats(stats);
#endif
}

void Page::DebugDumpNodeGraph(Node* node, int depth)
{
#if defined(_WIN32) || defined(WIN32) || defined(MW_DEBUG_TREE_LOG)
	static const char* sectionTypeNames[] =
	{
		"Document",
		"HTML",
		"Head",
		"Body",
		"Script",
		"Style",
		"Title"
	};

	for (int i = 0; i < depth; i++)
	{
		printf(" ");
	}

	switch (node->type)
	{
		case Node::Text:
		{
			TextElement::Data* data = static_cast<TextElement::Data*>(node);
			if (node->firstChild)
			{
				printf("<%s> [%d,%d:%d,%d]\n", nodeTypeNames[node->type], node->anchor.x, node->anchor.y, node->size.x, node->size.y);
			}
			else
			{
				printf("<%s> [%d,%d:%d,%d] %s\n", nodeTypeNames[node->type], node->anchor.x, node->anchor.y, node->size.x, node->size.y, data->text.GetDebug<char*>(__FILE__, __LINE__));
			}
		}
		break;
	case Node::SubText:
		{
			TextElement::Data* data = static_cast<TextElement::Data*>(node->parent.Get());
			SubTextElement::Data* subData = static_cast<SubTextElement::Data*>(node);
			char* text = data->text.GetDebug<char*>(__FILE__, __LINE__) + subData->startIndex;
			char temp = text[subData->length];
			text[subData->length] = 0;
			printf("<%s> [%d,%d:%d,%d] %s\n", nodeTypeNames[node->type], node->anchor.x, node->anchor.y, node->size.x, node->size.y, text);
			text[subData->length] = temp;
		}
		break;
	case Node::Option:
		{
			OptionNode::Data* data = static_cast<OptionNode::Data*>(node);
			printf("<%s> [%s]\n", nodeTypeNames[node->type], data->text);
		}
		break;
	case Node::Link:
		{
			LinkNode::Data* data = static_cast<LinkNode::Data*>(node);
			printf("<%s> [%d,%d:%d,%d] %s\n", nodeTypeNames[node->type], node->anchor.x, node->anchor.y, node->size.x, node->size.y, data->GetURL());
		}
		break;
	case Node::Section:
		{
			SectionElement::Data* data = static_cast<SectionElement::Data*>(node);
			printf("<%s> [%d,%d:%d,%d] %s\n", nodeTypeNames[node->type], node->anchor.x, node->anchor.y, node->size.x, node->size.y, sectionTypeNames[data->type]);
		}
		break;
	case Node::Form:
		{
			FormNode::Data* data = static_cast<FormNode::Data*>(node);
			printf("<%s> [%d,%d:%d,%d] action: %s\n", nodeTypeNames[node->type], node->anchor.x, node->anchor.y, node->size.x, node->size.y, data->action ? data->action : "NONE");
		}
		break;
	case Node::Style:
		{
			StyleNode::Data* data = static_cast<StyleNode::Data*>(node);
			printf("<%s> [%d,%d:%d,%d] ", nodeTypeNames[node->type], node->anchor.x, node->anchor.y, node->size.x, node->size.y);
			if (data->styleOverride.overrideMask.alignment)
			{
				switch (data->styleOverride.styleSettings.alignment)
				{
				case ElementAlignment::Center:
					printf("align center ");
					break;
				}
			}
			if (data->styleOverride.overrideMask.fontStyle)
			{
				if (data->styleOverride.styleSettings.fontStyle & FontStyle::Bold)
				{
					printf("bold ");
				}
				if (data->styleOverride.styleSettings.fontStyle & FontStyle::Italic)
				{
					printf("italic ");
				}
				if (data->styleOverride.styleSettings.fontStyle & FontStyle::Underline)
				{
					printf("underline ");
				}
			}

			printf("\n");
		}
		break;
	default:
		printf("<%s> [%d,%d:%d,%d]\n", nodeTypeNames[node->type], node->anchor.x, node->anchor.y, node->size.x, node->size.y);
		break;
	}

	for (Node* child = node->firstChild.Get(); child; child = child->next.Get())
	{
		DebugDumpNodeGraph(child, depth + 1);
	}
#else
	(void)node;
	(void)depth;
#endif
}

Node* Page::ProcessNextLoadTask(Node* lastNode, LoadTask& loadTask)
{
	Node* node;
	for (node = lastNode->GetNextInTree(); node; node = node->GetNextInTree())
	{
		if (IsSameHostImage(node, pageURL.url))
		{
			node->Handler().LoadContent(node, loadTask);
			if (loadTask.IsBusy())
			{
				return node;
			}
		}
	}

	Node* scanStartNode = layout.IsFinished() ? GetRootNode() : lastNode;
	for (node = scanStartNode->GetNextInTree(); node; node = node->GetNextInTree())
	{
		if (node && node->type == Node::Image)
		{
			node->Handler().LoadContent(node, loadTask);
			if (loadTask.IsBusy())
			{
				return node;
			}
		}
	}

	return nullptr;
}
