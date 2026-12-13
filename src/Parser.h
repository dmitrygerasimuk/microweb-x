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

#ifndef _PARSER_H_
#define _PARSER_H_

#include <stdint.h>
#include "Nodes/Section.h"
#include "Style.h"
#include "Stack.h"

class Page;
class Node;
struct Image;
class HTMLTagHandler;

struct TextEncoding
{
	enum Type
	{
		UTF8,
		ISO_8859_1,
		ISO_8859_2,
		CP1251,
		CP866
	};
};

struct HTMLParseContext
{
	Node* node;
	Node* lastChild;
	const HTMLTagHandler* tag;
	SectionElement::Type parseSection;
	ElementStyleHandle styleHandle;
	bool pushedPreLine;
	bool collapsedStyle;
};

class AttributeParser
{
public:
	AttributeParser(char* inAttributeString, bool useSemiColonAsDivider = false);
	~AttributeParser();
	bool Parse();
	
	char* Key() { return key; }
	char* Value() { return value; }
	int ValueAsInt() { return atoi(value); }
	
private:
	bool IsWhiteSpace(char c);
	void RestoreTerminators();
	void TerminateAt(char* position);
	
	char* key;
	char* value;
	char* attributeString;
	char* restorePosition[2];
	char restoreChar[2];
	int restoreCount;
	bool useSemiColonAsDivider;
};

class HTMLParser
{
public:
	HTMLParser(Page& page);

	void Reset();
	bool SetContentType(const char* contentType);
	bool SetContentType(char* contentType);
	void Parse(char* buffer, size_t count);
	void Write(const char* str);

	Page& page;

	void PushContext(Node* node, const HTMLTagHandler* tag);
	void PushStyleContext(ElementStyleOverride& styleOverride, const HTMLTagHandler* tag);
	void PopContext(const HTMLTagHandler* tag);
	HTMLParseContext& CurrentContext() { return contextStack.Top(); }
	SectionElement::Type CurrentSection() { return CurrentContext().parseSection; }
	const ElementStyle& CurrentStyle() { return StylePool::Get().GetStyle(CurrentContext().styleHandle); }
	HTMLParseContext* FindContextInStack(Node::Type nodeType);

	void EmitNode(Node* node);
	void EmitText(const char* text);
	void EmitImage(Image* image, int imageWidth, int imageHeight);

	void SetTextEncoding(TextEncoding::Type newType);

	void PushPreFormatted();
	void PopPreFormatted();

	static uint8_t ParseColourCode(const char* colourCode);

	static void ReplaceAmpersandEscapeSequences(char* buffer, bool replaceNonBreakingSpace = true);
	static const char* GetUnicodeString(int codePoint);

	void Finish();
	void* AllocateLayoutMemory(size_t size);
	bool IsFinished() { return parseState == ParseFinished; }

private:
	void ParseChar(char c);
	void UnwindContextStack();
	bool IsOutOfMemory();
	bool CheckOOM();
	void AbortOutOfMemory();
	bool CanUseCurrentContext();

	// Optional end tag handling for old HTML pages:
	// <dt>, <dd>, <li>, <p> are often not explicitly closed.
	void AutoCloseOptionalTagsBeforeOpen(const char* tagName);
	void AutoCloseDefinitionItemBeforeOpen(const char* tagName);
	void AutoCloseListItemBeforeOpen(const char* tagName);
	void AutoCloseParagraphBeforeOpen(const char* tagName);

	// Optional table tag handling for old/malformed HTML pages:
	// <td>/<th> may appear without <tr>, and new <tr>/<td> often
	// implicitly closes the previous row/cell.
	void AutoCloseTableBeforeOpen(const char* tagName);
	void AutoCloseTableBeforeClose(const char* tagName);
	const HTMLTagHandler* FindOpenTagInCurrentTable(const char* tagNameA, const char* tagNameB = nullptr);
	bool IsInsideCurrentTable() const;
	bool IsInsideTableRowInCurrentTable() const;
	void CloseInvalidContextsUntilTable();
	void EnsureImplicitTableRow();

	//HTMLNode* CreateNode(HTMLNode::NodeType nodeType, HTMLNode* parentNode);
	void AppendTextBuffer(char c);
	void FlushTextBuffer();
	static bool IsWhiteSpace(char c);

	void DebugDumpNodeGraph(Node* node, int depth = 0);

	enum ParseState
	{
		ParseText,
		ParsePossibleTag,
		ParseTag,
		ParseScriptText,
		ParseScriptPossibleClose,
		ParseScriptCloseTag,
		ParseScriptCloseTagEnd,
		ParseAmpersandEscape,
		ParseComment,
		ParseFinished,
		ParsePlainText
	};
	
	ParseState parseState;
	char textBuffer[2560];
	size_t textBufferSize;
	int escapeSequenceStartIndex;
	int scriptCloseTagMatchIndex;
	
	Stack<HTMLParseContext> contextStack;
	int contextStackSize;

	bool parsingUnicode;
	int unicodeByteCount;
	uint32_t unicodePoint;

	TextEncoding::Type textEncoding;

	unsigned int preformatted;
	unsigned int preLine;
};

#endif
