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

#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <ctype.h>
#include "Parser.h"
#include "Tags.h"
#include "Page.h"
#include "Unicode.inc"
#include "Nodes/Text.h"
#include "Nodes/ImgNode.h"
#include "Nodes/Break.h"
#include "Nodes/Select.h"
#include "Nodes/Button.h"
#include "Nodes/StyNode.h"
#include "Memory/Memory.h"
#include "Memory/MemoryLog.h"
#include "App.h"
#include "DataPack.h"

// debug
#include "Platform.h"
#include "Draw/Surface.h"
#include "App.h"

HTMLParser::HTMLParser(Page& inPage)
: page(inPage)
, contextStack(MemoryManager::pageAllocator)
, contextStackSize(0)
, parseState(ParseText)
, textBufferSize(0)
, scriptCloseTagMatchIndex(0)
, parsingUnicode(false)
, preformatted(0)
, preLine(0)
{
}

void HTMLParser::Reset()
{
	parseState = ParseText;
	textBufferSize = 0;
	scriptCloseTagMatchIndex = 0;
	preformatted = 0;
	preLine = 0;
	SetTextEncoding(TextEncoding::UTF8);

	contextStack.Reset();
	contextStackSize = -1;
	PushContext(page.GetRootNode(), nullptr);
}

HTMLParseContext* HTMLParser::FindContextInStack(Node::Type nodeType)
{
	for (Stack<HTMLParseContext>::Entry* entry = contextStack.top; entry; entry = entry->prev)
	{
		if (entry->obj.node && entry->obj.node->type == nodeType)
		{
			return &entry->obj;
		}
	}
	return nullptr;
}

static bool IsTagName(const HTMLTagHandler* tag, const char* name)
{
	return tag && tag->name && !stricmp(tag->name, name);
}

static Node* FindLastChild(Node* node)
{
	if (!node || !node->firstChild)
	{
		return nullptr;
	}

	Node* child = node->firstChild.Get();
	while (child->next)
	{
		child = child->next.Get();
	}
	return child;
}

static bool HasClassName(const char* classValue, const char* className)
{
    if (!classValue || !className)
    {
        return false;
    }

    int classNameLen = (int)strlen(className);
    const char* p = classValue;

    while (*p)
    {
        while (*p == ' ' || *p == '\t' || *p == '\r' || *p == '\n')
        {
            p++;
        }

        const char* start = p;

        while (*p && *p != ' ' && *p != '\t' && *p != '\r' && *p != '\n')
        {
            p++;
        }

        if ((p - start) == classNameLen && !strnicmp(start, className, classNameLen))
        {
            return true;
        }
    }

    return false;
}

void HTMLParser::AutoCloseDefinitionItemBeforeOpen(const char* tagName)
{
	if (stricmp(tagName, "dt") && stricmp(tagName, "dd"))
	{
		return;
	}

	for (Stack<HTMLParseContext>::Entry* entry = contextStack.top; entry; entry = entry->prev)
	{
		const HTMLTagHandler* tag = entry->obj.tag;

		if (!tag)
		{
			continue;
		}

		// Do not cross the parent definition list.
		if (IsTagName(tag, "dl"))
		{
			return;
		}

		// In old HTML, opening DT or DD implicitly closes the previous DT/DD.
		// This prevents trees like:
		// DL -> DT -> DD -> DT -> DD
		if (IsTagName(tag, "dt") || IsTagName(tag, "dd"))
		{
			PopContext(tag);
			return;
		}
	}
}

void HTMLParser::AutoCloseListItemBeforeOpen(const char* tagName)
{
	if (stricmp(tagName, "li"))
	{
		return;
	}

	for (Stack<HTMLParseContext>::Entry* entry = contextStack.top; entry; entry = entry->prev)
	{
		const HTMLTagHandler* tag = entry->obj.tag;

		if (!tag)
		{
			continue;
		}

		// Do not cross the parent list.
		if (IsTagName(tag, "ul") || IsTagName(tag, "ol"))
		{
			return;
		}

		// Opening a new LI implicitly closes the previous LI.
		if (IsTagName(tag, "li"))
		{
			PopContext(tag);
			return;
		}
	}
}

void HTMLParser::AutoCloseParagraphBeforeOpen(const char* tagName)
{
	static const char* blockTags[] =
	{
		"p",
		"div",
		"center",
		"blockquote",
		"pre",
		"table",
		"ul",
		"ol",
		"dl",
		"h1",
		"h2",
		"h3",
		"h4",
		"h5",
		"h6",
		"hr",
		"form"
	};

	bool closesParagraph = false;

	for (int i = 0; i < (int)(sizeof(blockTags) / sizeof(blockTags[0])); i++)
	{
		if (!stricmp(tagName, blockTags[i]))
		{
			closesParagraph = true;
			break;
		}
	}

	if (!closesParagraph)
	{
		return;
	}

	for (Stack<HTMLParseContext>::Entry* entry = contextStack.top; entry; entry = entry->prev)
	{
		const HTMLTagHandler* tag = entry->obj.tag;

		if (!tag)
		{
			continue;
		}

		if (IsTagName(tag, "p"))
		{
			PopContext(tag);
			return;
		}

		// Do not search too far through major structural containers.
		if (IsTagName(tag, "body") ||
			IsTagName(tag, "html") ||
			IsTagName(tag, "td") ||
			IsTagName(tag, "th"))
		{
			return;
		}
	}
}


const HTMLTagHandler* HTMLParser::FindOpenTagInCurrentTable(const char* tagNameA, const char* tagNameB)
{
	for (Stack<HTMLParseContext>::Entry* entry = contextStack.top; entry; entry = entry->prev)
	{
		const HTMLTagHandler* tag = entry->obj.tag;

		if (!tag)
		{
			continue;
		}

		if (IsTagName(tag, "table"))
		{
			return nullptr;
		}

		if (IsTagName(tag, tagNameA) || (tagNameB && IsTagName(tag, tagNameB)))
		{
			return tag;
		}
	}

	return nullptr;
}

bool HTMLParser::IsInsideCurrentTable() const
{
	for (Stack<HTMLParseContext>::Entry* entry = contextStack.top; entry; entry = entry->prev)
	{
		const HTMLTagHandler* tag = entry->obj.tag;

		if (!tag)
		{
			continue;
		}

		if (IsTagName(tag, "table"))
		{
			return true;
		}
	}

	return false;
}

bool HTMLParser::IsInsideTableRowInCurrentTable() const
{
	for (Stack<HTMLParseContext>::Entry* entry = contextStack.top; entry; entry = entry->prev)
	{
		const HTMLTagHandler* tag = entry->obj.tag;

		if (!tag)
		{
			continue;
		}

		if (IsTagName(tag, "tr"))
		{
			return true;
		}

		if (IsTagName(tag, "table"))
		{
			return false;
		}
	}

	return false;
}

void HTMLParser::CloseInvalidContextsUntilTable()
{
	while (contextStackSize >= 0 && contextStack.top)
	{
		const HTMLTagHandler* tag = contextStack.top->obj.tag;

		if (!tag)
		{
			return;
		}

		if (IsTagName(tag, "table"))
		{
			return;
		}

		PopContext(tag);
	}
}

void HTMLParser::EnsureImplicitTableRow()
{
	if (!IsInsideCurrentTable())
	{
		return;
	}

	if (IsInsideTableRowInCurrentTable())
	{
		return;
	}

	// If malformed content opened FONT/B/A/etc directly under TABLE,
	// close it before creating the implicit row. Otherwise TR would become
	// a child of that invalid wrapper instead of a direct child of TABLE.
	CloseInvalidContextsUntilTable();

	const HTMLTagHandler* trTag = DetermineTag("tr");
	if (trTag)
{
	char emptyAttrs[] = "";
	trTag->Open(*this, emptyAttrs);
}
}

void HTMLParser::AutoCloseTableBeforeOpen(const char* tagName)
{
	if (!tagName || !*tagName)
	{
		return;
	}

	// Old HTML permits:
	//   <table><td>...
	// Browsers implicitly create TR.
	if (!stricmp(tagName, "td") || !stricmp(tagName, "th"))
	{
		// New TD/TH implicitly closes previous TD/TH in the same table.
		while (true)
		{
			const HTMLTagHandler* cellTag = FindOpenTagInCurrentTable("td", "th");
			if (!cellTag)
			{
				break;
			}

			PopContext(cellTag);
		}

		EnsureImplicitTableRow();
		return;
	}

	if (!stricmp(tagName, "tr"))
	{
		// New TR implicitly closes any open cell and the previous row.
		while (true)
		{
			const HTMLTagHandler* cellTag = FindOpenTagInCurrentTable("td", "th");
			if (!cellTag)
			{
				break;
			}

			PopContext(cellTag);
		}

		while (true)
		{
			const HTMLTagHandler* rowTag = FindOpenTagInCurrentTable("tr");
			if (!rowTag)
			{
				break;
			}

			PopContext(rowTag);
		}

		return;
	}

	// These tags cannot legally appear inside a cell as children of that cell's
	// content. In malformed old pages they often mean "the table section ended".
	if (!stricmp(tagName, "table"))
	{
		// Nested tables are valid inside TD/TH, so do not auto-close cells here.
		return;
	}
}

void HTMLParser::AutoCloseTableBeforeClose(const char* tagName)
{
	if (!tagName || !*tagName)
	{
		return;
	}

	if (!stricmp(tagName, "tr"))
	{
		// </tr> also closes an open cell.
		while (true)
		{
			const HTMLTagHandler* cellTag = FindOpenTagInCurrentTable("td", "th");
			if (!cellTag)
			{
				break;
			}

			PopContext(cellTag);
		}

		return;
	}

	if (!stricmp(tagName, "table"))
	{
		// </table> closes pending TD/TH and TR first.
		while (true)
		{
			const HTMLTagHandler* cellTag = FindOpenTagInCurrentTable("td", "th");
			if (!cellTag)
			{
				break;
			}

			PopContext(cellTag);
		}

		while (true)
		{
			const HTMLTagHandler* rowTag = FindOpenTagInCurrentTable("tr");
			if (!rowTag)
			{
				break;
			}

			PopContext(rowTag);
		}

		return;
	}
}


void HTMLParser::AutoCloseOptionalTagsBeforeOpen(const char* tagName)
{
	if (!tagName || !*tagName || contextStackSize < 0)
	{
		return;
	}

	AutoCloseTableBeforeOpen(tagName);
	AutoCloseDefinitionItemBeforeOpen(tagName);
	AutoCloseListItemBeforeOpen(tagName);
	AutoCloseParagraphBeforeOpen(tagName);
}


bool HTMLParser::IsOutOfMemory()
{
	return MemoryManager::pageAllocator.GetError() != LinearAllocator::Error_None;
}

bool HTMLParser::CheckOOM()
{
	if (IsOutOfMemory())
	{
		AbortOutOfMemory();
		return true;
	}

	return false;
}

void HTMLParser::AbortOutOfMemory()
{
	if (parseState == ParseFinished)
	{
		return;
	}

	MemoryDebugLog("PARSER OOM abort state=%d text=%u stack=%d err=%u",
		(int)parseState,
		(unsigned)textBufferSize,
		(int)contextStackSize,
		(unsigned)MemoryManager::pageAllocator.GetError());

	page.GetApp().ui.SetStatusMessage("Out of memory loading page", StatusBarNode::GeneralStatus);

	textBufferSize = 0;
	textBuffer[0] = '\0';

	UnwindContextStack();

	parseState = ParseFinished;
	page.layout.MarkParsingComplete();
	page.GetApp().pageLoadTask.Stop();
}

bool HTMLParser::CanUseCurrentContext()
{
	if (parseState == ParseFinished)
	{
		return false;
	}

	if (contextStackSize < 0 || contextStack.top == NULL)
	{
		return false;
	}

	return contextStack.top->obj.node != NULL;
}


void HTMLParser::PushContext(Node* node, const HTMLTagHandler* tag)
{
	if (!node || CheckOOM())
	{
		return;
	}

	SectionElement::Type parentSection = SectionElement::Document;

	if (contextStackSize >= 0)
	{
		if (!CanUseCurrentContext())
		{
			return;
		}

		parentSection = CurrentSection();

		HTMLParseContext& parentContext = CurrentContext();
		Node* parentNode = parentContext.node;
		parentContext.lastChild = parentNode->AddChildAfter(node, parentContext.lastChild);
		node->styleHandle = parentContext.styleHandle;

		if (CheckOOM())
		{
			return;
		}

		node->Handler().ApplyStyle(node);
	}

	if (!contextStack.Push())
	{
		CheckOOM();
		return;
	}

	contextStackSize++;

	contextStack.Top().node = node;
	contextStack.Top().lastChild = FindLastChild(node);
	contextStack.Top().tag = tag;
	contextStack.Top().pushedPreLine = false;
	contextStack.Top().collapsedStyle = false;
	contextStack.Top().styleHandle = node->styleHandle;
	contextStack.Top().parseSection = contextStackSize > 0 ? parentSection : SectionElement::Document;

	if (node->type == Node::Section)
	{
		SectionElement::Data* data = static_cast<SectionElement::Data*>(node);
		contextStack.Top().parseSection = data->type;
	}

	//node->Handler().BeginLayoutContext(page.layout, node);
}

void HTMLParser::PushStyleContext(ElementStyleOverride& styleOverride, const HTMLTagHandler* tag)
{
	if (CheckOOM() || !CanUseCurrentContext())
	{
		return;
	}

	HTMLParseContext& parentContext = CurrentContext();
	ElementStyle style = StylePool::Get().GetStyle(parentContext.styleHandle);
	styleOverride.Apply(style);

	ElementStyleHandle styleHandle = parentContext.styleHandle;
	StylePool& pool = StylePool::Get();
	if (!pool.MatchesStyle(styleHandle, style))
	{
		styleHandle = pool.AddStyle(style);
		if (CheckOOM())
		{
			return;
		}
	}

	if (!contextStack.Push())
	{
		CheckOOM();
		return;
	}

	contextStackSize++;

	contextStack.Top().node = parentContext.node;
	contextStack.Top().lastChild = parentContext.lastChild;
	contextStack.Top().tag = tag;
	contextStack.Top().pushedPreLine = false;
	contextStack.Top().collapsedStyle = true;
	contextStack.Top().styleHandle = styleHandle;
	contextStack.Top().parseSection = parentContext.parseSection;
}


void HTMLParser::PopContext(const HTMLTagHandler* tag)
{
	if (parseState == ParseFinished || contextStackSize < 0)
	{
		return;
	}

	bool hasEntry = false;

	// Check that the context stack has this tag (in case of malformed HTML)
	for (Stack<HTMLParseContext>::Entry* entry = contextStack.top; entry; entry = entry->prev)
	{
		if (entry->obj.tag == tag)
		{
			hasEntry = true;
			break;
		}
	}

	if (!hasEntry)
	{
		return;
	}

	// Keep popping contexts until we get to the matching tag
	while (contextStackSize >= 0)
	{
		HTMLParseContext& parseContext = contextStack.Top();

		bool poppedPreLine = parseContext.pushedPreLine;
		const HTMLTagHandler* poppedTag = parseContext.tag;
		SectionElement::Type poppedSection = parseContext.parseSection;
		bool poppedCollapsedStyle = parseContext.collapsedStyle;
		Node* poppedNode = parseContext.node;
		Node* poppedLastChild = parseContext.lastChild;

		contextStack.Pop();
		contextStackSize--;

		if (poppedCollapsedStyle && contextStackSize >= 0 && contextStack.Top().node == poppedNode)
		{
			contextStack.Top().lastChild = poppedLastChild;
		}

		if (poppedPreLine && preLine > 0)
		{
			preLine--;
		}

		//parseContext.node->Handler().EndLayoutContext(page.layout, parseContext.node);

		if (poppedTag == tag)
		{
			// If the stack is emptied then we have finished parsing the document
			if (contextStackSize == 0 && poppedSection == SectionElement::HTML)
			{
#ifdef WIN32
				page.DebugDumpNodeGraph();
#endif
				//Finish();
				//page.GetApp().pageRenderer.RefreshAll();
				//page.GetApp().pageRenderer.MarkPageLayoutComplete();
			}

			return;
		}
	}

	MemoryDebugLog("PARSER pop-context failed tag=%p stack=%d state=%d err=%u",
		tag,
		(int)contextStackSize,
		(int)parseState,
		(unsigned)MemoryManager::pageAllocator.GetError());
}

void HTMLParser::Finish()
{
	if (parseState == ParseFinished)
	{
		return;
	}

	MemoryDebugLog("BOOT parser finish begin state=%d text=%u oom=%d",
		parseState,
		(unsigned)textBufferSize,
		IsOutOfMemory() ? 1 : 0);

	if (!IsOutOfMemory())
	{
		FlushTextBuffer();
		MemoryDebugLog("BOOT parser finish flushed");
	}
	else
	{
		textBufferSize = 0;
		textBuffer[0] = '\0';
		MemoryDebugLog("BOOT parser finish skipped-flush-oom");
	}

	parseState = ParseFinished;

	MemoryDebugLog("BOOT parser finish mark layout begin");
	page.layout.MarkParsingComplete();

	MemoryDebugLog("BOOT parser finish stop load begin");
	page.GetApp().pageLoadTask.Stop();

	MemoryDebugLog("BOOT parser finish done");
}


// After OOM the parser no longer writes to textBuffer. Layout can use it
// for stack entries, wrapped text and small tables until the next page reset.
void* HTMLParser::AllocateLayoutMemory(size_t size)
{
	if (!IsFinished() || !IsOutOfMemory())
		return nullptr;

	// Align the start even when the character buffer itself is unaligned.
	size_t mask = sizeof(void*) - 1;
	size_t offset = textBufferSize + ((0 - (uintptr_t)(textBuffer + textBufferSize)) & mask);
	if (offset > sizeof(textBuffer) || size > sizeof(textBuffer) - offset)
	{
		MemoryDebugLog("LAYOUT OOM buffer full used=%u request=%u", (unsigned)textBufferSize, (unsigned)size);
		return nullptr;
	}

	char* result = textBuffer + offset;
	textBufferSize = offset + size;
	return NormalizeFarPointer(result);
}

void HTMLParser::UnwindContextStack()
{
	while (contextStackSize >= 0)
	{
		contextStack.Pop();
		contextStackSize--;
	}
}

#define NUM_AMPERSAND_ESCAPE_SEQUENCES (sizeof(ampersandEscapeSequences) / (2 * sizeof(const char*)))
const char* ampersandEscapeSequences[] = 
{
	"quot",			"\"",
	"amp",			"&",
	"lt",			"<",
	"gt",			">",
	"nbsp",			"\x1f",
	"laquo",		"<<",
	"raquo",		">>",
	"bull",			"\x95",
	"iexcl",		"\xA1",					//	¡	161	&iexcl;	inverted exclamation mark
	"cent",			"\xA2",					//	¢	162	&cent;	cent sign
	"pound",		"\xA3",					//	£	163	&pound;	pound sign
	"curren",		"\xA4",					//	¤	164	&curren;	currency sign
	"yen",			"\xA5",					//	¥	165	&yen;	yen sign
	"brvbar",		"\xA6",					//	¦	166	&brvbar;	broken bar
	"sect",			"\xA7",					//	§	167	&sect;	section sign
	"uml",			"\xA8",					//	¨	168	&uml;	diaeresis
	"copy",			"\xA9",					//	©	169	&copy;	copyright sign
	"ordf",			"\xAA",					//	ª	170	&ordf;	feminine ordinal indicator
	"laquo",		"\xAB",					//	«	171	&laquo;	left-pointing double angle quotation mark
	"not",			"\xAC",					//	¬	172	&not;	not sign
	"shy",			"\xAD",					//	�­	173	&shy;	soft hyphen
	"reg",			"\xAE",					//	®	174	&reg;	registered sign
	"macr",			"\xAF",					//	¯	175	&macr;	macron
	"deg",			"\xB0",					//	°	176	&deg;	degree sign
	"plusmn",		"\xB1",					//	±	177	&plusmn;	plus-minus sign
	"sup2",			"\xB2",					//	²	178	&sup2;	superscript two
	"sup3",			"\xB3",					//	³	179	&sup3;	superscript three
	"acute",		"\xB4",					//	´	180	&acute;	acute accent
	"micro",		"\xB5",					//	µ	181	&micro;	micro sign
	"para",			"\xB6",					//	¶	182	&para;	pilcrow sign
	"middot",		"\xB7",					//	·	183	&middot;	middle dot
	"cedil",		"\xB8",					//	¸	184	&cedil;	cedilla
	"sup1",			"\xB9",					//	¹	185	&sup1;	superscript one
	"ordm",			"\xBA",					//	º	186	&ordm;	masculine ordinal indicator
	"raquo",		"\xBB",					//	»	187	&raquo;	right-pointing double angle quotation mark
	"frac14",		"\xBC",					//	¼	188	&frac14;	vulgar fraction one quarter
	"frac12",		"\xBD",					//	½	189	&frac12;	vulgar fraction one half
	"frac34",		"\xBE",					//	¾	190	&frac34;	vulgar fraction three quarters
	"iquest",		"\xBF",					//	¿	191	&iquest;	inverted question mark
	"Agrave",		"\xC0",					//	À	192	&Agrave;	Latin capital letter A with grave
	"Aacute",		"\xC1",					//	Á	193	&Aacute;	Latin capital letter A with acute
	"Acirc",		"\xC2",					//	Â	194	&Acirc;	Latin capital letter A with circumflex
	"Atilde",		"\xC3",					//	Ã	195	&Atilde;	Latin capital letter A with tilde
	"Auml",			"\xC4",					//	Ä	196	&Auml;	Latin capital letter A with diaeresis
	"Aring",		"\xC5",					//	Å	197	&Aring;	Latin capital letter A with ring above
	"AElig",		"\xC6",					//	Æ	198	&AElig;	Latin capital letter AE
	"Ccedil",		"\xC7",					//	Ç	199	&Ccedil;	Latin capital letter C with cedilla
	"Egrave",		"\xC8",					//	È	200	&Egrave;	Latin capital letter E with grave
	"Eacute",		"\xC9",					//	É	201	&Eacute;	Latin capital letter E with acute
	"Ecirc",		"\xCA",					//	Ê	202	&Ecirc;	Latin capital letter E with circumflex
	"Euml",			"\xCB",					//	Ë	203	&Euml;	Latin capital letter E with diaeresis
	"Igrave",		"\xCC",					//	Ì	204	&Igrave;	Latin capital letter I with grave
	"Iacute",		"\xCD",					//	Í	205	&Iacute;	Latin capital letter I with acute
	"Icirc",		"\xCE",					//	Î	206	&Icirc;	Latin capital letter I with circumflex
	"Iuml",			"\xCF",					//	Ï	207	&Iuml;	Latin capital letter I with diaeresis
	"ETH",			"\xD0",					//	Ð	208	&ETH;	Latin capital letter Eth
	"Ntilde",		"\xD1",					//	Ñ	209	&Ntilde;	Latin capital letter N with tilde
	"Ograve",		"\xD2",					//	Ò	210	&Ograve;	Latin capital letter O with grave
	"Oacute",		"\xD3",					//	Ó	211	&Oacute;	Latin capital letter O with acute
	"Ocirc",		"\xD4",					//	Ô	212	&Ocirc;	Latin capital letter O with circumflex
	"Otilde",		"\xD5",					//	Õ	213	&Otilde;	Latin capital letter O with tilde
	"Ouml",			"\xD6",					//	Ö	214	&Ouml;	Latin capital letter O with diaeresis
	"times",		"\xD7",					//	×	215	&times;	multiplication sign
	"Oslash",		"\xD8",					//	Ø	216	&Oslash;	Latin capital letter O with stroke
	"Ugrave",		"\xD9",					//	Ù	217	&Ugrave;	Latin capital letter U with grave
	"Uacute",		"\xDA",					//	Ú	218	&Uacute;	Latin capital letter U with acute
	"Ucirc",		"\xDB",					//	Û	219	&Ucirc;	Latin capital letter U with circumflex
	"Uuml",			"\xDC",					//	Ü	220	&Uuml;	Latin capital letter U with diaeresis
	"Yacute",		"\xDD",					//	Ý	221	&Yacute;	Latin capital letter Y with acute
	"THORN",		"\xDE",					//	Þ	222	&THORN;	Latin capital letter Thorn
	"szlig",		"\xDF",					//	ß	223	&szlig;	Latin small letter sharp s
	"agrave",		"\xE0",					//	à	224	&agrave;	Latin small letter a with grave
	"aacute",		"\xE1",					//	á	225	&aacute;	Latin small letter a with acute
	"acirc",		"\xE2",					//	â	226	&acirc;	Latin small letter a with circumflex
	"atilde",		"\xE3",					//	ã	227	&atilde;	Latin small letter a with tilde
	"auml",			"\xE4",					//	ä	228	&auml;	Latin small letter a with diaeresis
	"aring",		"\xE5",					//	å	229	&aring;	Latin small letter a with ring above
	"aelig",		"\xE6",					//	æ	230	&aelig;	Latin small letter ae
	"ccedil",		"\xE7",					//	ç	231	&ccedil;	Latin small letter c with cedilla
	"egrave",		"\xE8",					//	è	232	&egrave;	Latin small letter e with grave
	"eacute",		"\xE9",					//	é	233	&eacute;	Latin small letter e with acute
	"ecirc",		"\xEA",					//	ê	234	&ecirc;	Latin small letter e with circumflex
	"euml",			"\xEB",					//	ë	235	&euml;	Latin small letter e with diaeresis
	"igrave",		"\xEC",					//	ì	236	&igrave;	Latin small letter i with grave
	"iacute",		"\xED",					//	í	237	&iacute;	Latin small letter i with acute
	"icirc",		"\xEE",					//	î	238	&icirc;	Latin small letter i with circumflex
	"iuml",			"\xEF",					//	ï	239	&iuml;	Latin small letter i with diaeresis
	"eth",			"\xF0",					//	ð	240	&eth;	Latin small letter eth
	"ntilde",		"\xF1",					//	ñ	241	&ntilde;	Latin small letter n with tilde
	"ograve",		"\xF2",					//	ò	242	&ograve;	Latin small letter o with grave
	"oacute",		"\xF3",					//	ó	243	&oacute;	Latin small letter o with acute
	"ocirc",		"\xF4",					//	ô	244	&ocirc;	Latin small letter o with circumflex
	"otilde",		"\xF5",					//	õ	245	&otilde;	Latin small letter o with tilde
	"ouml",			"\xF6",					//	ö	246	&ouml;	Latin small letter o with diaeresis
	"divide",		"\xF7",					//	÷	247	&divide;	division sign
	"oslash",		"\xF8",					//	ø	248	&oslash;	Latin small letter o with stroke
	"ugrave",		"\xF9",					//	ù	249	&ugrave;	Latin small letter u with grave
	"uacute",		"\xFA",					//	ú	250	&uacute;	Latin small letter u with acute
	"ucirc",		"\xFB",					//	û	251	&ucirc;	Latin small letter u with circumflex
	"uuml",			"\xFC",					//	ü	252	&uuml;	Latin small letter u with diaeresis
	"yacute",		"\xFD",					//	ý	253	&yacute;	Latin small letter y with acute
	"thorn",		"\xFE",					//	þ	254	&thorn;	Latin small letter thorn
	"yuml",			"\xFF",					//	ÿ	255	&yuml;	Latin small letter y with diaeresis

};

void HTMLParser::AppendTextBuffer(char c)
{
	if(textBufferSize == sizeof(textBuffer) - 1)
	{
		FlushTextBuffer();
		if (parseState == ParseFinished || CheckOOM())
		{
			return;
		}
	}
	if(textBufferSize < sizeof(textBuffer) - 1)
	{
		textBuffer[textBufferSize] = c;
		textBufferSize++;
	}
}

void HTMLParser::EmitText(const char* text)
{
	if (CheckOOM())
	{
		return;
	}

	Node* node = TextElement::Construct(MemoryManager::pageAllocator, text);
	if (!node)
	{
		CheckOOM();
		return;
	}

	EmitNode(node);
}


void HTMLParser::EmitNode(Node* node)
{
	if (!node || CheckOOM())
	{
		return;
	}

	if (!CanUseCurrentContext())
	{
		return;
	}

	HTMLParseContext& currentContext = CurrentContext();
	Node* currentContextNode = currentContext.node;

	// Check if this is part of a table - if so, make sure we are in a cell
	Node* tableContainer = nullptr;
	for (Node* n = currentContextNode; n; n = n->parent.Get())
	{
		if (n->type == Node::Table)
		{
			tableContainer = n;
			break;
		}
	}

	if (tableContainer)
	{
		bool isInCell = false;

		for (Node* n = currentContextNode; n && n != tableContainer; n = n->parent.Get())
		{
			if (n->type == Node::TableCell)
			{
				isInCell = true;
				break;
			}
		}

		if (!isInCell)
		{
			// Don't emit the node. In other browsers the content gets emitted before the table?
			return;
		}
	}

	Node* parentNode = currentContextNode;
	currentContext.lastChild = parentNode->AddChildAfter(node, currentContext.lastChild);
	node->styleHandle = currentContext.styleHandle;

	if (CheckOOM())
	{
		return;
	}

	node->Handler().ApplyStyle(node);
	page.layout.OnNodeEmitted(node);
}


void HTMLParser::EmitImage(Image* image, int imageWidth, int imageHeight)
{
	if (CheckOOM())
	{
		return;
	}

	Node* node = ImageNode::Construct(MemoryManager::pageAllocator);
	if (!node)
	{
		CheckOOM();
		return;
	}

	node->size.x = imageWidth;
	node->size.y = imageHeight;
	EmitNode(node);
}


void HTMLParser::FlushTextBuffer()
{
	if (parseState == ParseFinished)
	{
		textBufferSize = 0;
		textBuffer[0] = '\0';
		return;
	}

	if (CheckOOM())
	{
		return;
	}

	textBuffer[textBufferSize] = '\0';
	
	switch(parseState)
	{
		case ParseText:
		{
			if(textBufferSize > 0)
			{
				HTMLParseContext* optionContext = FindContextInStack(Node::Option);
				HTMLParseContext* buttonContext = FindContextInStack(Node::Button);

				if (optionContext)
				{
					OptionNode::Data* option = static_cast<OptionNode::Data*>(optionContext->node);
					if (option)
					{
						option->text = MemoryManager::pageAllocator.AllocString(textBuffer);
						if (CheckOOM())
						{
							return;
						}
					}
				}
				else if (buttonContext)
				{
					ButtonNode::Data* button = static_cast<ButtonNode::Data*>(buttonContext->node);
					if (button)
					{
						button->buttonText = MemoryManager::pageAllocator.AllocString(textBuffer);
						if (CheckOOM())
						{
							return;
						}
					}
				}
				else
				{
					if (!CanUseCurrentContext())
					{
						break;
					}

					switch (CurrentSection())
					{
					case SectionElement::Title:
						page.SetTitle(textBuffer);
						break;

					case SectionElement::Script:
					case SectionElement::Style:
						break;

					default:
					case SectionElement::Document:
					case SectionElement::Body:
					case SectionElement::HTML:
						EmitText(textBuffer);
						break;
					}
				}
			}
		}
		break;
		
		case ParseTag:
		{
			if (textBufferSize > 0)
			{
				char* tagStr = textBuffer;
				bool isCloseTag = false;

				if (tagStr[0] == '/')
				{
					isCloseTag = true;
					tagStr++;
					while (IsWhiteSpace(*tagStr))
					{
						tagStr++;
					}
				}

				char* attributeStr = tagStr;
				while (*attributeStr && !IsWhiteSpace(*attributeStr))
				{
					attributeStr++;
				}

				if (*attributeStr)
				{
					*attributeStr = '\0';
					attributeStr++;
				}

				// Support XHTML-style empty tags without a space before slash:
				// <br/>, <hr/>, <img/>
				int tagNameLen = (int)strlen(tagStr);
				if (tagNameLen > 0 && tagStr[tagNameLen - 1] == '/')
				{
					tagStr[tagNameLen - 1] = '\0';
				}

				const HTMLTagHandler* tagHandler = DetermineTag(tagStr);
				if (!tagHandler)
				{
					break;
				}

				if (isCloseTag)
				{
					AutoCloseTableBeforeClose(tagStr);

					if (CheckOOM() || parseState == ParseFinished)
					{
						break;
					}

					tagHandler->Close(*this);
				}	
				else
				{
					AutoCloseOptionalTagsBeforeOpen(tagStr);

					if (CheckOOM() || parseState == ParseFinished)
					{
						break;
					}

					Stack<HTMLParseContext>::Entry* oldTop = contextStack.top;

					tagHandler->Open(*this, attributeStr);

					if (CheckOOM() || !CanUseCurrentContext())
					{
						break;
					}

					if (oldTop != contextStack.top && !CurrentContext().collapsedStyle)
					{
						AttributeParser attributes(attributeStr);

						while (attributes.Parse())
						{
							if (CheckOOM() || !CanUseCurrentContext())
							{
								break;
							}

							Node* contextNode = CurrentContext().node;
							if (!contextNode)
							{
								break;
							}

							if (!stricmp(attributes.Key(), "align"))
							{
								ElementStyle style = contextNode->GetStyle();

								if (!stricmp(attributes.Value(), "center"))
								{
									style.alignment = ElementAlignment::Center;
								}
								else if (!stricmp(attributes.Value(), "left"))
								{
									style.alignment = ElementAlignment::Left;
								}
								else if (!stricmp(attributes.Value(), "right"))
								{
									style.alignment = ElementAlignment::Right;
								}

								contextNode->SetStyle(style);
								CurrentContext().styleHandle = contextNode->styleHandle;
							}
							else if (!stricmp(attributes.Key(), "name"))
							{
								if (App::Get().ui.jumpTagName &&
									!stricmp(attributes.Value(), App::Get().ui.jumpTagName + 1))
								{
									App::Get().ui.jumpNode = contextNode;
								}
							}
							else if (!stricmp(attributes.Key(), "class"))
							{
								if (HasClassName(attributes.Value(), "qt") ||
									HasClassName(attributes.Value(), "pre") ||
									HasClassName(attributes.Value(), "code"))
								{
									preLine++;
									CurrentContext().pushedPreLine = true;
								}
							}
						}
					}
				}
			}
		}		
		break;

		case ParseAmpersandEscape:
		{
			// Flush everything before the escape sequence started.
			if (escapeSequenceStartIndex)
			{
				textBufferSize = escapeSequenceStartIndex;
				parseState = ParseText;

				FlushTextBuffer();

				if (parseState == ParseFinished || CheckOOM())
				{
					return;
				}

				parseState = ParseAmpersandEscape;
				textBuffer[escapeSequenceStartIndex] = '&';

				memmove(textBuffer,
					textBuffer + escapeSequenceStartIndex,
					strlen(textBuffer + escapeSequenceStartIndex) + 1);
			}

			return;
		}
		break;

		case ParsePlainText:
		{
			if(textBufferSize)
			{
				EmitText(textBuffer);
			}
		}
		break;

		default:
			break;
	}
	
	textBufferSize = 0;
	textBuffer[0] = '\0';
}


static bool IsUTF8Charset(const char* charset)
{
	return !stricmp(charset, "utf-8") || !stricmp(charset, "utf8");
}

static bool IsLatin1Charset(const char* charset)
{
	return !stricmp(charset, "ISO-8859-1") || !stricmp(charset, "Windows-1252");
}

static bool IsLatin2Charset(const char* charset)
{
	return !stricmp(charset, "ISO-8859-2") || !stricmp(charset, "Windows-1250");
}

static bool IsCP1251Charset(const char* charset)
{
	return !stricmp(charset, "Windows-1251") || !stricmp(charset, "CP1251") || !stricmp(charset, "CP-1251");
}

static bool IsCP866Charset(const char* charset)
{
	return !stricmp(charset, "CP866") || !stricmp(charset, "CP-866") || !stricmp(charset, "IBM866") || !stricmp(charset, "866");
}

static const char* GetCyrillicTransliteration(int unicodePoint)
{
	static const char* upper[] =
	{
		"A", "B", "V", "G", "D", "E", "Zh", "Z",
		"I", "Y", "K", "L", "M", "N", "O", "P",
		"R", "S", "T", "U", "F", "Kh", "Ts", "Ch",
		"Sh", "Sch", "", "Y", "", "E", "Yu", "Ya"
	};
	static const char* lower[] =
	{
		"a", "b", "v", "g", "d", "e", "zh", "z",
		"i", "y", "k", "l", "m", "n", "o", "p",
		"r", "s", "t", "u", "f", "kh", "ts", "ch",
		"sh", "sch", "", "y", "", "e", "yu", "ya"
	};

	if (unicodePoint == 0x0401)
	{
		return "Yo";
	}
	if (unicodePoint == 0x0451)
	{
		return "yo";
	}
	if (unicodePoint >= 0x0410 && unicodePoint <= 0x042f)
	{
		return upper[unicodePoint - 0x0410];
	}
	if (unicodePoint >= 0x0430 && unicodePoint <= 0x044f)
	{
		return lower[unicodePoint - 0x0430];
	}
	return NULL;
}

static int UnicodeToCP1251(int unicodePoint)
{
	if (unicodePoint == 0x0401)
	{
		return 0xa8;
	}
	if (unicodePoint == 0x0451)
	{
		return 0xb8;
	}
	if (unicodePoint >= 0x0410 && unicodePoint <= 0x042f)
	{
		return 0xc0 + unicodePoint - 0x0410;
	}
	if (unicodePoint >= 0x0430 && unicodePoint <= 0x044f)
	{
		return 0xe0 + unicodePoint - 0x0430;
	}
	return -1;
}

static int CP866ToUnicode(unsigned char code)
{
	if (code >= 0x80 && code <= 0x9f)
	{
		return 0x0410 + code - 0x80;
	}
	if (code >= 0xa0 && code <= 0xaf)
	{
		return 0x0430 + code - 0xa0;
	}
	if (code >= 0xe0 && code <= 0xef)
	{
		return 0x0440 + code - 0xe0;
	}
	if (code == 0xf0)
	{
		return 0x0401;
	}
	if (code == 0xf1)
	{
		return 0x0451;
	}
	return -1;
}

static const char* GetSingleByteString(unsigned char code)
{
	static char buffer[2];
	buffer[0] = (char)code;
	buffer[1] = '\0';
	return buffer;
}

static const char* GetCP1251String(unsigned char code)
{
	if (!App::config.transliterateCyrillic)
	{
		return GetSingleByteString(code);
	}

	if (code == 0xa8)
	{
		return "Yo";
	}
	if (code == 0xb8)
	{
		return "yo";
	}
	if (code >= 0xc0 && code <= 0xdf)
	{
		return GetCyrillicTransliteration(0x0410 + code - 0xc0);
	}
	if (code >= 0xe0)
	{
		return GetCyrillicTransliteration(0x0430 + code - 0xe0);
	}
	return "?";
}

static const char* GetCP866String(unsigned char code)
{
	int unicodePoint = CP866ToUnicode(code);
	if (unicodePoint >= 0)
	{
		if (App::config.transliterateCyrillic)
		{
			return GetCyrillicTransliteration(unicodePoint);
		}

		return GetSingleByteString((unsigned char)UnicodeToCP1251(unicodePoint));
	}

	return App::config.transliterateCyrillic ? "?" : GetSingleByteString(code);
}

const char* HTMLParser::GetUnicodeString(int unicodePoint)
{
	TextEncodingPage* encodingPage = NULL;
	const char* cyrillicText = NULL;
	int cp1251Code = UnicodeToCP1251(unicodePoint);

	if (cp1251Code >= 0)
	{
		if (App::config.transliterateCyrillic)
		{
			cyrillicText = GetCyrillicTransliteration(unicodePoint);
			if (cyrillicText)
			{
				return cyrillicText;
			}
		}
		return GetSingleByteString((unsigned char)cp1251Code);
	}

	if (unicodePoint >= 0x80 && unicodePoint <= 0xff)
	{
		encodingPage = &UTF8_Latin1Supplement;
		unicodePoint -= 0x80;
	}
	else if (unicodePoint >= 0x100 && unicodePoint <= 0x17f)
	{
		encodingPage = &UTF8_LatinExtendedA;
		unicodePoint -= 0x100;
	}

	if (encodingPage)
	{
		return encodingPage->replacement[unicodePoint];
	}
	else
	{
		return "?";
	}
}

void HTMLParser::ReplaceAmpersandEscapeSequences(char* buffer, bool replaceNonBreakingSpace)
{
	while (*buffer)
	{
		if (*buffer == '&')
		{
			buffer++;

			// Find length of sequence
			int escapeSequenceLength = 0;
			while (buffer[escapeSequenceLength] && buffer[escapeSequenceLength] != ';' && !IsWhiteSpace(buffer[escapeSequenceLength]))
			{
				escapeSequenceLength++;
			}
			bool correctlyTerminated = buffer[escapeSequenceLength] == ';';
			char* nextBufferPosition = correctlyTerminated ? buffer + escapeSequenceLength + 1 : buffer + escapeSequenceLength;

			if(escapeSequenceLength > 0)
			{
				if (*buffer == '#')
				{
					int number = 0;

					// This is a entity number
					if (buffer[1] == 'x' || buffer[1] == 'X')
					{
						// Hex number
						number = strtol(buffer + 2, NULL, 16);
					}
					else
					{
						number = atoi(buffer + 1);
					}
					buffer--;

					if (number > FIRST_FONT_GLYPH && number < 128)
					{
						*buffer = (char)(number);
						strcpy(buffer + 1, nextBufferPosition);
					}
					else
					{
						const char* unicodeReplacementText = GetUnicodeString(number);
						int replacementTextLength = (int)strlen(unicodeReplacementText);
						memcpy(buffer, unicodeReplacementText, replacementTextLength);
						strcpy(buffer + replacementTextLength, nextBufferPosition);
						buffer += replacementTextLength - 1;
					}
				}
				else
				{
					int matchingEscapeSequence = -1;

					for (int n = 0; n < NUM_AMPERSAND_ESCAPE_SEQUENCES; n++)
					{
						const char* escapeSequence = ampersandEscapeSequences[n * 2];
						bool matching = true;

						for (int i = 0; i < escapeSequenceLength; i++)
						{
							if (escapeSequence[i] == '\0')
							{
								matching = false;
								break;
							}
							if (buffer[i] != escapeSequence[i])
							{
								matching = false;
								break;
							}
						}

						if (matching && escapeSequence[escapeSequenceLength] == '\0')
						{
							matchingEscapeSequence = n;
							break;
						}
					}

					if (matchingEscapeSequence == -1)
					{
						for (int n = 0; n < NUM_AMPERSAND_ESCAPE_SEQUENCES; n++)
						{
							// Look again but this time non case sensitive comparison
							const char* escapeSequence = ampersandEscapeSequences[n * 2];
							bool matching = true;

							for (int i = 0; i < escapeSequenceLength; i++)
							{
								if (escapeSequence[i] == '\0')
								{
									matching = false;
									break;
								}
								if (tolower(buffer[i]) != tolower(escapeSequence[i]))
								{
									matching = false;
									break;
								}
							}

							if (matching && escapeSequence[escapeSequenceLength] == '\0')
							{
								matchingEscapeSequence = n;
								break;
							}
						}
					}

					if (matchingEscapeSequence != -1)
					{
						buffer--;	// One step backwards to write over the &
						const char* replacementText = ampersandEscapeSequences[matchingEscapeSequence * 2 + 1];
						int replacementTextLength = (int)strlen(replacementText);
						memcpy(buffer, replacementText, replacementTextLength);
						strcpy(buffer + replacementTextLength, nextBufferPosition);

						if (replaceNonBreakingSpace && *buffer == '\x1f')
						{
							*buffer = ' ';
						}

						buffer += replacementTextLength - 1;
					}
				}
			}
		}
		buffer++;
	}
}

bool HTMLParser::IsWhiteSpace(char c)
{
	return c == ' ' || c == '\n' || c == '\t' || c == '\r';
}

void HTMLParser::Write(const char* str)
{
	Parse((char*) str, strlen(str));
}

void HTMLParser::Parse(char* buffer, size_t count)
{
	while (count && parseState != ParseFinished && !IsOutOfMemory())
	{
		char c = *buffer++;
		count--;

		if ((unsigned char)c > 127)
		{
			switch (textEncoding)
			{
			case TextEncoding::UTF8:
				if (!parsingUnicode)
				{
					parsingUnicode = true;
					unicodePoint = 0;

					unsigned char code = (unsigned char)(c);
					if ((code & 0xe0) == 0xc0)		// Starts with 110
					{
						unicodeByteCount = 2;
						unicodePoint = (code & 0x1f);
					}
					else if ((code & 0xf0) == 0xe0)		// Starts with 1110
					{
						unicodeByteCount = 3;
						unicodePoint = (code & 0xf);
					}
					else if ((code & 0xf8) == 0xf0)		// Starts with 11110
					{
						unicodeByteCount = 4;
						unicodePoint = (code & 0x7);
					}
					else
					{
						// Invalid
						parsingUnicode = false;
					}

					if (parsingUnicode)
					{
						unicodeByteCount--;
						unicodePoint <<= 6;
					}
				}
				else
				{
					unsigned char code = (unsigned char)(c);

					unicodePoint |= (code & 0x3f);
					unicodeByteCount--;

					if (unicodeByteCount)
					{
						unicodePoint <<= 6;
					}
					else
					{
						// Unicode point is complete
						parsingUnicode = false;

						const char* unicodeReplacement = GetUnicodeString(unicodePoint);
						for (const char* s = unicodeReplacement; s && *s; s++)
						{
							ParseChar(*s); if (parseState == ParseFinished || IsOutOfMemory()) 	{break;}
						}
					}
				}
				break;

			case TextEncoding::ISO_8859_1:
				for (const char* s = ISO_8859_1_Encoding.replacement[(unsigned char)c - 128]; s && *s; s++)
				{
					ParseChar(*s); if (parseState == ParseFinished || IsOutOfMemory()) 	{break;}
				}
				break;

			case TextEncoding::ISO_8859_2:
				for (const char* s = ISO_8859_2_Encoding.replacement[(unsigned char)c - 128]; s && *s; s++)
				{
					ParseChar(*s); if (parseState == ParseFinished || IsOutOfMemory()) 	{break;}
				}
				break;

			case TextEncoding::CP1251:
				for (const char* s = GetCP1251String((unsigned char)c); s && *s; s++)
				{
					ParseChar(*s); if (parseState == ParseFinished || IsOutOfMemory()) 	{break;}
				}
				break;

			case TextEncoding::CP866:
				for (const char* s = GetCP866String((unsigned char)c); s && *s; s++)
				{
					ParseChar(*s); if (parseState == ParseFinished || IsOutOfMemory()) 	{break;}
				}
				break;
			}
		}
		else
		{
			parsingUnicode = false;
			ParseChar(c);
		}
	}

	CheckOOM();
}

void HTMLParser::SetTextEncoding(TextEncoding::Type newType)
{
	textEncoding = newType;
	parsingUnicode = false;
}

void HTMLParser::PushPreFormatted()
{
	preformatted++;
}

void HTMLParser::PopPreFormatted()
{
	if (preformatted > 0)
	{
		preformatted--;
	}
}

void HTMLParser::ParseChar(char c)
{
	if (parseState == ParseFinished)
	{
		return;
	}

	switch(parseState)
	{
		case ParseText:
		if(c == '<')
		{
			parseState = ParsePossibleTag;
		}
		else if(c == '&')
		{
			parseState = ParseAmpersandEscape;
			escapeSequenceStartIndex = (int)textBufferSize;
			AppendTextBuffer(c);
		}
		else
		{
		if (preformatted)
			{
				if (c == '\n')
				{
					FlushTextBuffer();
				
					EmitNode(BreakNode::Construct(MemoryManager::pageAllocator));
					// TODO-refactor
					//page.BreakTextLine();
					break;
				}
				else if (c == '\r')
				{
					break;
				}
			}
			else
			{
				if (preLine && c == '\n')
				{
					FlushTextBuffer();
				
					EmitNode(BreakNode::Construct(MemoryManager::pageAllocator));
					// TODO-refactor
					//page.BreakTextLine();
					break;
				}
				else if (preLine && c == '\r')
				{
					break;
				}
			
				if (IsWhiteSpace(c))
				{
					c = ' ';
					if (textBufferSize == 0)
					{
						// TODO-refactor
						//page.FlagLeadingWhiteSpace();
						break;
					}
					else
					{
						if (IsWhiteSpace(textBuffer[textBufferSize - 1]))
						{
							break;
						}
					}
				}
			}

			AppendTextBuffer(c);
		}
		break;
			
		case ParsePossibleTag:
		parseState = ParseText;
		if(IsWhiteSpace(c))
		{
			AppendTextBuffer('<');
			AppendTextBuffer(' ');
		}
		else
		{
			FlushTextBuffer();
			parseState = ParseTag;
			AppendTextBuffer(c);
		}
		break;
			
		case ParseTag:
		if(c == '>')
		{
			FlushTextBuffer();
			parseState = CanUseCurrentContext() && CurrentSection() == SectionElement::Script
				? ParseScriptText
				: ParseText;
		}
		else
		{
			AppendTextBuffer(c);

			if (textBufferSize == 3 && textBuffer[0] == '!' && textBuffer[1] == '-' && textBuffer[2] == '-')
			{
				parseState = ParseComment;
				textBufferSize = 0;
			}
		}
			
		break;

		// Script contents are raw text. Only a matching closing tag is significant.
		case ParseScriptText:
		if (c == '<')
		{
			parseState = ParseScriptPossibleClose;
		}
		break;

		case ParseScriptPossibleClose:
		if (c == '/')
		{
			scriptCloseTagMatchIndex = 0;
			parseState = ParseScriptCloseTag;
		}
		else if (c != '<')
		{
			parseState = ParseScriptText;
		}
		break;

		case ParseScriptCloseTag:
		{
			static const char scriptTagName[] = "script";
			if (tolower((unsigned char)c) == scriptTagName[scriptCloseTagMatchIndex])
			{
				scriptCloseTagMatchIndex++;
				if (scriptTagName[scriptCloseTagMatchIndex] == '\0')
				{
					parseState = ParseScriptCloseTagEnd;
				}
			}
			else
			{
				scriptCloseTagMatchIndex = 0;
				parseState = c == '<' ? ParseScriptPossibleClose : ParseScriptText;
			}
		}
		break;

		case ParseScriptCloseTagEnd:
		if (c == '>')
		{
			const HTMLTagHandler* scriptTag = DetermineTag("script");
			scriptTag->Close(*this);
			scriptCloseTagMatchIndex = 0;
			parseState = ParseText;
		}
		else if (!IsWhiteSpace(c) && c != '/')
		{
			scriptCloseTagMatchIndex = 0;
			parseState = c == '<' ? ParseScriptPossibleClose : ParseScriptText;
		}
		break;
			
		case ParseAmpersandEscape:
		AppendTextBuffer(c);
		if(c == ';' || IsWhiteSpace(c))
		{
			textBuffer[textBufferSize] = '\0';
			ReplaceAmpersandEscapeSequences(textBuffer + escapeSequenceStartIndex, false);
			textBufferSize = strlen(textBuffer + escapeSequenceStartIndex) + escapeSequenceStartIndex;

			parseState = ParseText;
		}
		break;

		case ParseComment:
		if (c == '-')
		{
			if (textBufferSize < 2)
			{
				textBuffer[textBufferSize++] = c;
			}
		}
		else if (c == '>' && textBufferSize == 2)
		{
			textBufferSize = 0;
			parseState = ParseText;
		}
		else
		{
			textBufferSize = 0;
		}
		break;

		case ParsePlainText:
		if (c == '\n')
		{
			bool isEmptyLine = textBufferSize == 0;
			FlushTextBuffer();

			int padding = Assets.GetFont(0, FontStyle::Monospace)->glyphHeight;
			EmitNode(BreakNode::Construct(MemoryManager::pageAllocator, isEmptyLine ? padding : 0));
			// TODO-refactor
			//page.BreakTextLine();
			break;
		}
		else if (c == '\t')
		{
			int spaces = 8 - (textBufferSize % 8);
			for (int i = 0; i < spaces; i++)
			{
				AppendTextBuffer(' ');
			}
		}
		else if (c == '\r')
		{
			break;
		}
		else AppendTextBuffer(c);
		break;
	}
	
}

static char emptyAttributeString[] = "";

AttributeParser::AttributeParser(char* inAttributeString, bool semiColonAsDivider)
: key(NULL)
, value(NULL)
, attributeString(inAttributeString ? inAttributeString : emptyAttributeString)
, restoreCount(0)
, useSemiColonAsDivider(semiColonAsDivider)
{
	restorePosition[0] = restorePosition[1] = NULL;
	restoreChar[0] = restoreChar[1] = '\0';
}

AttributeParser::~AttributeParser()
{
	RestoreTerminators();
}

void AttributeParser::RestoreTerminators()
{
	while (restoreCount > 0)
	{
		restoreCount--;
		*restorePosition[restoreCount] = restoreChar[restoreCount];
		restorePosition[restoreCount] = NULL;
		restoreChar[restoreCount] = '\0';
	}
}

void AttributeParser::TerminateAt(char* position)
{
	if (!position || *position == '\0')
	{
		return;
	}

	if (restoreCount < 2)
	{
		restorePosition[restoreCount] = position;
		restoreChar[restoreCount] = *position;
		restoreCount++;
	}
	*position = '\0';
}

bool AttributeParser::Parse()
{
	RestoreTerminators();
	key = value = NULL;

	// Skip any white space
	while(*attributeString && IsWhiteSpace(*attributeString))
	{
		attributeString++;
	}
	if(*attributeString == '\0')
	{
		return false;
	}
	
	bool foundEquals = false;
	
	// Parse key
	if(*attributeString == '"')
	{
		attributeString++;
		key = attributeString;
		while(*attributeString != '"')
		{
			if(*attributeString == '\0')
			{
				return false;
			}
			attributeString++;
		}
		TerminateAt(attributeString);
		attributeString++;
	}
	else if (*attributeString == '\'')
	{
		attributeString++;
		key = attributeString;
		while (*attributeString != '\'')
		{
			if (*attributeString == '\0')
			{
				return false;
			}
			attributeString++;
		}
		TerminateAt(attributeString);
		attributeString++;
	}
	else
	{
		key = attributeString;
		while(!IsWhiteSpace(*attributeString))
		{
			if(*attributeString == '\0')
			{
				// Key but no value
				value = attributeString;
				return true;
			}
			if(*attributeString == '=')
			{
				foundEquals = true;
				break;
			}
			attributeString++;
		}
		TerminateAt(attributeString);
		attributeString++;
	}
	
	// Parse =
	while(!foundEquals)
	{
		if(*attributeString == '\0')
		{
			// Key but no value
			value = attributeString;
			return true;
		}
		if(*attributeString == '=')
		{
			attributeString++;
			break;
		}
		if(!IsWhiteSpace(*attributeString))
		{
			// Key but no value
			value = key + strlen(key);
			return true;
		}
		attributeString++;
	}
	
	// Skip any white space
	while(*attributeString && IsWhiteSpace(*attributeString))
	{
		attributeString++;
	}
	if(*attributeString == '\0')
	{
		return false;
	}
	
	// Parse value
	if(*attributeString == '"')
	{
		attributeString++;
		value = attributeString;
		while(*attributeString != '"')
		{
			if(*attributeString == '\0')
			{
				return false;
			}
			attributeString++;
		}
		TerminateAt(attributeString);
		attributeString++;
	}
	else if (*attributeString == '\'')
	{
		attributeString++;
		value = attributeString;
		while (*attributeString != '\'')
		{
			if (*attributeString == '\0')
			{
				return false;
			}
			attributeString++;
		}
		TerminateAt(attributeString);
		attributeString++;
	}
	else
	{
		value = attributeString;
		while(*attributeString && !IsWhiteSpace(*attributeString))
		{
			attributeString++;
		}
		
		if(*attributeString)
		{
			TerminateAt(attributeString);
			attributeString++;
		}
	}
			
	return true;
}

bool AttributeParser::IsWhiteSpace(char c)
{
	return c == ' ' || c == '\n' || c == '\t' || (useSemiColonAsDivider && c == ';');
}

NamedColour namedColours[] =
{
	{ "black",	RGB332(0x00, 0x00, 0x00) },
	{ "white",	RGB332(0xff, 0xff, 0xff) },
	{ "gray",	RGB332(0x80, 0x80, 0x80) },
	{ "grey",	RGB332(0x80, 0x80, 0x80) },
	//	{ "silver", RGB332(0xc0, 0xc0, 0xc0) },
	{ "silver", RGB332(0xa0, 0xa0, 0xa0) },
	{ "red",	RGB332(0xff, 0x00, 0x00) },
	{ "maroon", RGB332(0x80, 0x00, 0x00) },
	{ "yellow", RGB332(0xff, 0xff, 0x00) },
	{ "olive",	RGB332(0x80, 0x80, 0x00) },
	{ "lime",	RGB332(0x00, 0xff, 0x00) },
	{ "green",	RGB332(0x00, 0x80, 0x00) },
	{ "aqua",	RGB332(0x00, 0xff, 0xff) },
	{ "teal",	RGB332(0x00, 0x80, 0x80) },
	{ "blue",	RGB332(0x00, 0x00, 0xff) },
	{ "navy",	RGB332(0x00, 0x00, 0x80) },
	{ "fuchsia",RGB332(0xff, 0x00, 0xff) },
	{ "purple",	RGB332(0x80, 0x00, 0x80) },
	{ "orange",	RGB332(0xff, 0xa5, 0x00) }
};

#define NUM_NAMED_COLOURS (sizeof(namedColours) / sizeof(NamedColour))

static int HexDigitValue(char c)
{
	if (c >= '0' && c <= '9')
	{
		return c - '0';
	}
	if (c >= 'a' && c <= 'f')
	{
		return c - 'a' + 10;
	}
	if (c >= 'A' && c <= 'F')
	{
		return c - 'A' + 10;
	}
	return -1;
}

static bool ParseHexByte(const char* text, uint8_t& value)
{
	int high = HexDigitValue(text[0]);
	int low = HexDigitValue(text[1]);
	if (high < 0 || low < 0)
	{
		return false;
	}
	value = (uint8_t)((high << 4) | low);
	return true;
}

static bool ParseHexNibble(const char* text, uint8_t& value)
{
	int digit = HexDigitValue(*text);
	if (digit < 0)
	{
		return false;
	}
	value = (uint8_t)(digit | (digit << 4));
	return true;
}

uint8_t HTMLParser::ParseColourCode(const char* colourCode)
{
	if (colourCode[0] == '#')
	{
		uint8_t red = 0, green = 0, blue = 0;
		int codeLength = (int)strlen(colourCode + 1);
		if (codeLength == 6 || codeLength == 8)
		{
			ParseHexByte(colourCode + 1, red);
			ParseHexByte(colourCode + 3, green);
			ParseHexByte(colourCode + 5, blue);
		}
		else if (codeLength == 3 || codeLength == 4)
		{
			ParseHexNibble(colourCode + 1, red);
			ParseHexNibble(colourCode + 2, green);
			ParseHexNibble(colourCode + 3, blue);
		}

		if (Platform::video->paletteLUT)
		{
			return Platform::video->paletteLUT[RGB332(red, green, blue)];
		}

		int grey = red + green + blue;
		return grey > (127 * 3) ? 1 : 0;
	}
	else
	{
		for (int n = 0; n < NUM_NAMED_COLOURS; n++)
		{
			if (!stricmp(namedColours[n].name, colourCode))
			{
				uint8_t rgb332 = namedColours[n].colour;
				if (Platform::video->paletteLUT)
				{
					return Platform::video->paletteLUT[rgb332];
				}
				else
				{
					return (rgb332 & 0xda) != 0;
				}
			}
		}
	}
	return 0;
}

bool HTMLParser::SetContentType(const char* contentType)
{
	if (!contentType || strlen(contentType) == 0)
	{
		// If content type is absent, assume text/html
		return true;
	}

	char contentTypeBuffer[64];
	int n = 0;
	while (n < (int)sizeof(contentTypeBuffer) - 1 && contentType[n])
	{
		contentTypeBuffer[n] = contentType[n];
		n++;
	}
	contentTypeBuffer[n] = '\0';
	return SetContentType(contentTypeBuffer);
}

bool HTMLParser::SetContentType(char* contentType)
{
	if (!contentType || contentType[0] == '\0')
	{
		// If content type is absent, assume text/html
		return true;
	}

	AttributeParser contentTypeParser(contentType, true);
	bool isSupportedFormat = false;

	while (contentTypeParser.Parse())
	{
		if (!stricmp(contentTypeParser.Key(), "charset"))
		{
			if (IsUTF8Charset(contentTypeParser.Value()))
			{
				SetTextEncoding(TextEncoding::UTF8);
			}
			else if (IsLatin1Charset(contentTypeParser.Value()))
			{
				SetTextEncoding(TextEncoding::ISO_8859_1);
			}
			else if (IsLatin2Charset(contentTypeParser.Value()))
			{
				SetTextEncoding(TextEncoding::ISO_8859_2);
			}
			else if (IsCP1251Charset(contentTypeParser.Value()))
			{
				SetTextEncoding(TextEncoding::CP1251);
			}
			else if (IsCP866Charset(contentTypeParser.Value()))
			{
				SetTextEncoding(TextEncoding::CP866);
			}
		}
		else if (!stricmp(contentTypeParser.Key(), "text/plain"))
		{
			isSupportedFormat = true;
			parseState = ParsePlainText;
			ElementStyleOverride styleOverride;
			styleOverride.SetFontStyle(FontStyle::Monospace);
			styleOverride.SetFontSize(0);
			PushStyleContext(styleOverride, nullptr);
			PushPreFormatted();
		}
		else if (!stricmp(contentTypeParser.Key(), "image/gif") ||
	!stricmp(contentTypeParser.Key(), "image/png") ||
	!stricmp(contentTypeParser.Key(), "image/jpeg"))
{
	isSupportedFormat = true;

	ImageNode::Data* imageNode = ImageNode::Construct(MemoryManager::pageAllocator);
	if (!imageNode)
	{
		CheckOOM();
		return false;
	}

	imageNode->SetSource(page.pageURL.url);
	if (CheckOOM())
	{
		return false;
	}

	EmitNode(imageNode);

	if (parseState != ParseFinished)
	{
		Finish();
	}
}
		else if (!stricmp(contentTypeParser.Key(), "text/html"))
		{
			isSupportedFormat = true;
		}
	}

	return isSupportedFormat;
}
