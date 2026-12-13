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

#include "Platform.h"
#include "Interface.h"
#include "App.h"
#include "KeyCodes.h"
#include "Nodes/Section.h"
#include "Nodes/Button.h"
#include "Nodes/Field.h"
#include "Nodes/LinkNode.h"
#include "Nodes/Text.h"
#include "Nodes/Status.h"
#include "Nodes/ImgNode.h"
#include "Nodes/Scroll.h"
#include "Nodes/Select.h"
#include "Draw/Surface.h"
#include "DataPack.h"
#include "Event.h"
#include "Image/Decoder.h"
#include "Memory/Memory.h"
#include "Memory/MemoryLog.h"

#define MOUSE_BUTTON_LEFT   1
#define MOUSE_BUTTON_RIGHT  2
#define MOUSE_BUTTON_MIDDLE 4
#define MOUSE_BUTTON_CHORD  (MOUSE_BUTTON_LEFT | MOUSE_BUTTON_RIGHT)


AppInterface::AppInterface(App& inApp) : app(inApp)
{
	oldMouseX = -1;
	oldMouseY = -1;
	oldButtons = 0;
	middleScrollActive = false;
	middleScrollLastY = 0;	
	oldPageHeight = 0;
	contextMenuActive = false;
	quitConfirmPending = false;
	contextMenuRect.Clear();
	contextMenuSelected = 0;
	contextMenuLink = nullptr;
	contextMenuImage = nullptr;
	contextMenuText = "";
	contextMenuRowCount = 0;

	hoverNode = nullptr;
	focusedNode = nullptr;
	jumpTagName = nullptr;
	jumpNode = nullptr;
	rootInterfaceNode = nullptr;
	titleNode = nullptr;
	backButtonNode = nullptr;
	forwardButtonNode = nullptr;
	addressBarNode = nullptr;
	statusBarNode = nullptr;
	scrollBarNode = nullptr;
	scrollPositionX = 0;
	scrollPositionY = 0;
	pageHeightForDimensionScaling = 0;
	windowRect.Clear();
	titleBuffer[0] = '\0';
}

void AppInterface::Init()
{
	MemoryDebugLog("BOOT ui generate nodes begin");
	GenerateInterfaceNodes();
	MemoryDebugLog("BOOT ui generate nodes done");

	MemoryDebugLog("BOOT ui set title begin");
	SetTitle("MicroWeb");
	MemoryDebugLog("BOOT ui set title done");

	DrawContext context(Platform::video->drawSurface, 0, 0, Platform::video->screenWidth, Platform::video->screenHeight);
	MemoryDebugLog("BOOT ui draw interface begin");
	DrawInterfaceNodes(context);
	MemoryDebugLog("BOOT ui draw interface done");
}

void AppInterface::Reset()
{
	CloseContextMenu(false);
	quitConfirmPending = false;
	scrollPositionX = 0;
	scrollPositionY = 0;
	middleScrollActive = false;
	middleScrollLastY = 0;
	oldPageHeight = 0;


	if (focusedNode && !IsInterfaceNode(focusedNode))
	{
		focusedNode = nullptr;
	}
	focusedNode = nullptr;
	if (hoverNode && !IsInterfaceNode(hoverNode))
	{
		hoverNode = nullptr;
		Platform::input->SetMouseCursor(MouseCursor::Pointer);
	}
	jumpTagName = nullptr;
	jumpNode = nullptr;

	ClearStatusMessage(StatusBarNode::HoverStatus);
	ClearStatusMessage(StatusBarNode::GeneralStatus);
	UpdatePageScrollBar();
}

void AppInterface::Update()
{
	int buttons, mouseX, mouseY;
	Platform::input->GetMouseStatus(buttons, mouseX, mouseY);
	bool allowContextMenu = !app.IsBulkTransferActive();

	if (HandleMiddleScroll(mouseX, mouseY, buttons))

	{
		oldMouseX = mouseX;
		oldMouseY = mouseY;
		oldButtons = buttons;
		return;
	}
	
	if (contextMenuActive)
	{
		UpdateContextMenu(mouseX, mouseY, buttons);
		oldMouseX = mouseX;
		oldMouseY = mouseY;
		oldButtons = buttons;
		return;
	}
	
	

	Node* oldHoverNode = hoverNode;

	if (hoverNode && !IsOverNode(hoverNode, mouseX, mouseY))
	{
		hoverNode = PickNode(mouseX, mouseY);
	}
	else if (!hoverNode && (mouseX != oldMouseX || mouseY != oldMouseY))
	{
		hoverNode = PickNode(mouseX, mouseY);
	}

	int clickX, clickY;

	if (allowContextMenu && (buttons & 2) && !(oldButtons & 2) && mouseY >= titleNode->anchor.y + titleNode->size.y)
	{
		bool pageArea = mouseX >= windowRect.x && mouseY >= windowRect.y && mouseX < windowRect.x + windowRect.width && mouseY < windowRect.y + windowRect.height;
		hoverNode = PickNode(mouseX, mouseY);
		OpenContextMenu(mouseX, mouseY, hoverNode, pageArea);
		oldMouseX = mouseX;
		oldMouseY = mouseY;
		oldButtons = buttons;
		return;
	}

	if (Platform::input->GetMouseButtonPress(clickX, clickY))
	{
		hoverNode = PickNode(clickX, clickY);
		HandleClick(clickX, clickY);
	}

	if ((buttons & 1) && (oldButtons & 1) && (mouseX != oldMouseX || mouseY != oldMouseY))
	{
		HandleDrag(mouseX, mouseY);
	}

	if (Platform::input->GetMouseButtonRelease(clickX, clickY))
	{
		HandleRelease(clickX, clickY);
	}

	oldMouseX = mouseX;
	oldMouseY = mouseY;
	oldButtons = buttons;

	if (hoverNode != oldHoverNode)
	{
		bool hasHoverStatusMessage = false;

		if (hoverNode)
		{
			switch (hoverNode->type)
			{
			case Node::Link:
				Platform::input->SetMouseCursor(MouseCursor::Hand);
				{
					LinkNode::Data* linkData = static_cast<LinkNode::Data*>(hoverNode);
					if (linkData->GetURL())
					{
						SetStatusMessage(URL::GenerateFromRelative(app.page.pageURL.url, linkData->GetURL()).url, StatusBarNode::HoverStatus);
						hasHoverStatusMessage = true;
					}
				}
				break;
			case Node::TextField:
				Platform::input->SetMouseCursor(MouseCursor::TextSelect);
				break;
			case Node::Image:
				{
					ImageNode::Data* imageData = static_cast<ImageNode::Data*>(hoverNode);
					char* altText = imageData->GetAltText();
					if (altText)
					{
						SetStatusMessage(altText, StatusBarNode::HoverStatus);
						hasHoverStatusMessage = true;
					}
					Platform::input->SetMouseCursor(MouseCursor::Pointer);
				}
				break;
			default:
				Platform::input->SetMouseCursor(MouseCursor::Pointer);
				break;
			}
		}
		else
		{
			Platform::input->SetMouseCursor(MouseCursor::Pointer);
		}

		if (!hasHoverStatusMessage)
		{
			ClearStatusMessage(StatusBarNode::HoverStatus);
		}

		if(0)
		{
			// For debugging picking
			Platform::input->HideMouse();
			if (hoverNode)
			{
				DrawContext context;
				app.pageRenderer.GenerateDrawContext(context, hoverNode);
				context.surface->InvertRect(context, hoverNode->anchor.x, hoverNode->anchor.y, hoverNode->size.x, hoverNode->size.y);
			}
			if (oldHoverNode)
			{
				DrawContext context;
				app.pageRenderer.GenerateDrawContext(context, oldHoverNode);
				context.surface->InvertRect(context, oldHoverNode->anchor.x, oldHoverNode->anchor.y, oldHoverNode->size.x, oldHoverNode->size.y);
			}
			Platform::input->ShowMouse();
		}

	}
	

	InputButtonCode keyPress;
	int scrollDelta = 0;

	 

	while (keyPress = Platform::input->GetKeyPress())
	{
		 

		if (keyPress == KEYCODE_CTRL_SPACE)
		{
			if (allowContextMenu)
			{
				OpenContextMenuForKeyboard();
			}
			continue;
		}

		if (focusedNode && focusedNode->Handler().HandleEvent(focusedNode, Event(app, Event::KeyPress, keyPress)))
		{
			continue;
		}

		switch (keyPress)
		{

			case KEYCODE_ESCAPE:
			{
				ImageDecoder* decoder = ImageDecoder::Get();
				if (decoder && decoder->RequestCancel())
				{
					SetStatusMessage("Cancelling image decode...", StatusBarNode::GeneralStatus);
				}
				else
				{
					SetStatusMessage("Press Ctrl+Q or F10 to exit", StatusBarNode::GeneralStatus);
				}
			}
			break;
//		case KEYCODE_MOUSE_LEFT:
//			HandleClick();
//			break;
		case KEYCODE_CTRL_Q:
case KEYCODE_CTRL_X:
case KEYCODE_ALT_X:
case KEYCODE_ALT_F4:
case KEYCODE_F10:
	app.Close();
	break;

		case KEYCODE_ARROW_UP:
			scrollDelta -= 8;
			break;
		case KEYCODE_ARROW_DOWN:
			scrollDelta += 8;
			break;
		case KEYCODE_ARROW_LEFT:
			if(scrollPositionX >= 8)
				scrollPositionX -= 8;
			app.pageRenderer.RefreshAll();
			break;
		case KEYCODE_ARROW_RIGHT:
			scrollPositionX += 8;
			app.pageRenderer.RefreshAll();
			break;
		case KEYCODE_PAGE_UP:
			scrollDelta -= (windowRect.height - 24);
			break;
		case KEYCODE_SHIFT_SPACE:
			scrollDelta -= (windowRect.height - 24);
			break;
		case KEYCODE_PAGE_DOWN:
			scrollDelta += (windowRect.height - 24);
			break;
		case KEYCODE_SPACE:
			scrollDelta += (windowRect.height - 24);
			break;
		case KEYCODE_HOME:
			ScrollAbsolute(0);
			break;
		case KEYCODE_END:
			{
				int end = app.pageRenderer.GetVisiblePageHeight() - windowRect.height;
				if (end > 0)
				{
					ScrollAbsolute(end);
				}
			}
			break;
		case KEYCODE_BACKSPACE:
			app.PreviousPage();
			break;
		case KEYCODE_F2:
		{
			Platform::video->InvertVideoOutput();
		}
			break;
		case KEYCODE_CTRL_L:
		case KEYCODE_F6:
			FocusNode(addressBarNode);
			break;
		case KEYCODE_F5:
			app.ReloadPage();
			break;
		case KEYCODE_F3:
			ToggleStatusAndTitleBar();
			break;
		case KEYCODE_F7:
			app.DebugPumpNetwork();
			break;

		case KEYCODE_TAB:
			CycleNodes(1);
			break;
		case KEYCODE_SHIFT_TAB:
			CycleNodes(-1);
			break;

		case 'm':
		{
			char tempMessage[100];
			MemoryManager::GenerateMemoryReport(tempMessage);
			SetStatusMessage(tempMessage, StatusBarNode::GeneralStatus);
		}
			break;

#ifdef _WIN32
		case 'n':
		{
			app.page.DebugDumpNodeGraph();
		}
		break;

		case 'h':
		{
			if (hoverNode != NULL)
			{
				app.page.DebugDumpNodeGraph(hoverNode, 0);
			}
			else
			{
				int buttons, mouseX, mouseY;
				Platform::input->GetMouseStatus(buttons, mouseX, mouseY);

				hoverNode = PickNode(mouseX, mouseY);
				if (hoverNode != NULL)
				{
					app.page.DebugDumpNodeGraph(hoverNode, 0);
				}
			}
		}
		break;
#endif

		default:
//			printf("%x\n", keyPress);
			break;
		}
	}

	if (scrollDelta)
	{
		ScrollRelative(scrollDelta);
	}

	if (jumpNode)
	{
		Node* node = App::Get().ui.jumpNode;
		while (node && node->size.IsZero())
		{
			node = node->GetNextInTree();
		}

		if (node)
		{
			int jumpPosition = node->anchor.y;

			if (app.page.layout.IsFinished() || jumpPosition + windowRect.height < app.pageRenderer.GetVisiblePageHeight())
			{
				ScrollAbsolute(jumpPosition);
				jumpNode = nullptr;
			}			
		}
	}
}

const char* AppInterface::GetContextName(Node* node, bool pageArea)
{
	if (!node)
	{
		return pageArea ? "page" : "screen";
	}
	if (node == addressBarNode)
	{
		return "address bar";
	}
	if (node == statusBarNode)
	{
		return "status bar";
	}
	if (node == backButtonNode)
	{
		return "back button";
	}
	if (node == forwardButtonNode)
	{
		return "forward button";
	}
	if (node == scrollBarNode)
	{
		return "scroll bar";
	}

	switch (node->type)
	{
	case Node::Link:
		return "link";
	case Node::Image:
		return "image";
	case Node::TextField:
		return IsInterfaceNode(node) ? "address bar" : "text field";
	case Node::Button:
		return "button";
	case Node::Select:
		return "select";
	case Node::CheckBox:
		return "checkbox";
	case Node::Text:
	case Node::SubText:
		return "text";
	default:
		break;
	}

	if (IsInterfaceNode(node))
	{
		return "interface";
	}
	return "page";
}

static Node* GetContextImage(Node* node, int x, int y, bool keyboard)
{
	if (node && node->type == Node::Link)
	{
		if (keyboard)
		{
			// A focused link may wrap an image in a style node.
			while (node && node->type != Node::Image)
			{
				node = node->firstChild.Get();
				if (node && node->next)
					return nullptr;
			}
		}
		else
		{
			node = node->Handler().PickLeafChild(node, x, y);
		}
	}
	if (!node || node->type != Node::Image)
		return nullptr;

	ImageNode::Data* image = static_cast<ImageNode::Data*>(node);
	const char* source = image->HasSource() ? image->GetSource() : nullptr;
	return source && *source ? node : nullptr;
}

void AppInterface::BuildContextMenu()
{
	// Keep row assignments stable if an image finishes while the menu is open.
	int count = 0;
	contextMenuActions[count++] = GoBack;
	contextMenuActions[count++] = GoForward;
	if (contextMenuImage)
	{
		if (static_cast<ImageNode::Data*>(contextMenuImage)->state != ImageNode::FinishedDownloadingContent)
			contextMenuActions[count++] = ShowImage;
		contextMenuActions[count++] = DownloadImage;
	}
	if (contextMenuLink)
		contextMenuActions[count++] = DownloadLink;
	if (app.page.pageURL.url[0])
		contextMenuActions[count++] = DownloadPage;
	contextMenuActions[count++] = ToggleImages;
	if (App::config.loadImages)
	{
		contextMenuActions[count++] = ToggleJpeg;
		contextMenuActions[count++] = ToggleJpegQuality;
	}
	contextMenuRowCount = count;
}

const char* AppInterface::ContextMenuLabel(int row) const
{
	switch (contextMenuActions[row])
	{
	case GoBack: return "Go Back";
	case GoForward: return "Go Forward";
	case ShowImage: return "Show image";
	case DownloadImage: return "Download image";
	case DownloadLink: return "Download link";
	case DownloadPage: return "Download page";
	case ToggleImages: return App::config.loadImages ? "Images: ON" : "Images: OFF";
	case ToggleJpeg: return App::config.loadJpeg ? "JPEG: ON" : "JPEG: OFF";
	case ToggleJpegQuality: return App::config.fastJpegPalette ? "JPEG best: OFF" : "JPEG best: ON";
	default: return "";
	}
}

const char* AppInterface::ContextDownloadURL(int action) const
{
	const char* pageURL = app.page.pageURL.url;
	const char* target;
	if (action == DownloadPage)
		return pageURL;
	if (action == DownloadImage && contextMenuImage)
		target = static_cast<ImageNode::Data*>(contextMenuImage)->GetSource();
	else if (action == DownloadLink && contextMenuLink)
		target = static_cast<LinkNode::Data*>(contextMenuLink)->GetURL();
	else
		return nullptr;

	return target && *target ? URL::GenerateFromRelative(pageURL, target).url : nullptr;
}

void AppInterface::OpenContextMenu(int mouseX, int mouseY, Node* node, bool pageArea, bool keyboard)
{
	if (contextMenuActive)
	{
		CloseContextMenu(true);
	}
	if (focusedNode && focusedNode->type == Node::Select)
	{
		FocusNode(nullptr);
	}

	contextMenuActive = true;
	contextMenuSelected = 0;
	contextMenuLink = pageArea ? node : nullptr;
	while (contextMenuLink && contextMenuLink->type != Node::Link)
		contextMenuLink = contextMenuLink->parent.Get();
	if (contextMenuLink)
	{
		const char* href = static_cast<LinkNode::Data*>(contextMenuLink)->GetURL();
		if (!href || !*href)
			contextMenuLink = nullptr;
	}
	int pageX = mouseX, pageY = mouseY;
	TransformScreenToPage(pageX, pageY);
	contextMenuImage = pageArea ? GetContextImage(node, pageX, pageY, keyboard) : nullptr;
	contextMenuText = GetContextName(node, pageArea);
	BuildContextMenu();

	Font* font = Assets.GetFont(1, FontStyle::Regular);
	int menuWidth = 0;
	for (int n = 0; n < contextMenuRowCount; n++)
	{
		int rowWidth = font->CalculateWidth(ContextMenuLabel(n), FontStyle::Regular);
		if (rowWidth > menuWidth)
		{
			menuWidth = rowWidth;
		}
	}
	menuWidth += 8;
	if (menuWidth < 80)
	{
		menuWidth = 80;
	}

	contextMenuRect.width = menuWidth;
	contextMenuRect.height = font->glyphHeight * contextMenuRowCount + 2;
	contextMenuRect.x = mouseX;
	contextMenuRect.y = mouseY;
	if (contextMenuRect.x + contextMenuRect.width > Platform::video->screenWidth)
	{
		contextMenuRect.x = Platform::video->screenWidth - contextMenuRect.width;
	}
	int menuBottom = windowRect.y + windowRect.height;
	if (contextMenuRect.y + contextMenuRect.height > menuBottom)
	{
		contextMenuRect.y = menuBottom - contextMenuRect.height;
	}
	if (contextMenuRect.x < 0)
	{
		contextMenuRect.x = 0;
	}
	if (contextMenuRect.y < 0)
	{
		contextMenuRect.y = 0;
	}
	int minMenuY = titleNode->anchor.y + titleNode->size.y;
	if (contextMenuRect.y < minMenuY)
	{
		contextMenuRect.y = minMenuY;
	}

	MemoryDebugLog("CTX menu open x=%d y=%d node=%p context=%s", mouseX, mouseY, node, contextMenuText);
	SetStatusMessage(contextMenuText, StatusBarNode::HoverStatus);
	DrawContextMenu();
}

void AppInterface::OpenContextMenuForKeyboard()
{
	Node* node = focusedNode ? focusedNode : hoverNode;
	bool pageArea = true;
	int x = windowRect.x + windowRect.width / 2;
	int y = windowRect.y + 8;

	if (node)
	{
		pageArea = !IsInterfaceNode(node);
		Rect nodeRect;
		node->CalculateEncapsulatingRect(nodeRect);
		x = nodeRect.x + 2;
		y = nodeRect.y + nodeRect.height + 1;
		if (pageArea)
		{
			x += windowRect.x - scrollPositionX;
			y += windowRect.y - scrollPositionY;
		}
	}

	OpenContextMenu(x, y, node, pageArea, true);
}

void AppInterface::CloseContextMenu(bool redraw)
{
	if (!contextMenuActive)
	{
		return;
	}

	MemoryDebugLog("CTX menu close redraw=%d context=%s", redraw, contextMenuText);
	contextMenuActive = false;
	ClearStatusMessage(StatusBarNode::HoverStatus);
	contextMenuLink = nullptr;
	contextMenuImage = nullptr;

	if (redraw)
	{
		RedrawAfterContextMenu();
	}
}

void AppInterface::RedrawAfterContextMenu()
{
	int menuLeft = contextMenuRect.x;
	int menuTop = contextMenuRect.y;
	int menuRight = contextMenuRect.x + contextMenuRect.width;
	int menuBottom = contextMenuRect.y + contextMenuRect.height;
	if (menuRight <= menuLeft || menuBottom <= menuTop)
	{
		return;
	}

	if (menuLeft < 0)
	{
		menuLeft = 0;
	}
	if (menuTop < 0)
	{
		menuTop = 0;
	}
	if (menuRight > Platform::video->screenWidth)
	{
		menuRight = Platform::video->screenWidth;
	}
	if (menuBottom > Platform::video->screenHeight)
	{
		menuBottom = Platform::video->screenHeight;
	}
	if (menuRight <= menuLeft || menuBottom <= menuTop)
	{
		return;
	}

	int pageLeft = menuLeft;
	int pageTop = menuTop;
	int pageRight = menuRight;
	int pageBottom = menuBottom;
	if (pageLeft < windowRect.x)
	{
		pageLeft = windowRect.x;
	}
	if (pageTop < windowRect.y)
	{
		pageTop = windowRect.y;
	}
	if (pageRight > windowRect.x + windowRect.width)
	{
		pageRight = windowRect.x + windowRect.width;
	}
	if (pageBottom > windowRect.y + windowRect.height)
	{
		pageBottom = windowRect.y + windowRect.height;
	}

	bool hasPageArea = pageRight > pageLeft && pageBottom > pageTop;
	MemoryDebugLog("CTX redraw rect x=%d y=%d w=%d h=%d page=%d",
		menuLeft, menuTop, menuRight - menuLeft, menuBottom - menuTop, hasPageArea);

	if (hasPageArea)
	{
		app.pageRenderer.MarkScreenRegionDirty(pageLeft, pageTop, pageRight, pageBottom);
	}

	if (!hasPageArea)
	{
		RedrawContextMenuInterfaceArea(menuLeft, menuTop, menuRight, menuBottom);
		return;
	}

	if (menuTop < pageTop)
	{
		RedrawContextMenuInterfaceArea(menuLeft, menuTop, menuRight, pageTop);
	}
	if (pageBottom < menuBottom)
	{
		RedrawContextMenuInterfaceArea(menuLeft, pageBottom, menuRight, menuBottom);
	}
	if (menuLeft < pageLeft)
	{
		RedrawContextMenuInterfaceArea(menuLeft, pageTop, pageLeft, pageBottom);
	}
	if (pageRight < menuRight)
	{
		RedrawContextMenuInterfaceArea(pageRight, pageTop, menuRight, pageBottom);
	}
}

void AppInterface::RedrawContextMenuInterfaceArea(int left, int top, int right, int bottom)
{
	if (right <= left || bottom <= top)
	{
		return;
	}

	DrawContext context(Platform::video->drawSurface, left, top, right, bottom);
	Platform::input->HideMouse();
	context.surface->FillRect(context, left, top, right - left, bottom - top, Platform::video->colourScheme.pageColour);
	Platform::input->ShowMouse();
	DrawInterfaceNodes(context, false);
}

void AppInterface::DrawContextMenu()
{
	if (!contextMenuActive)
	{
		return;
	}

	Font* font = Assets.GetFont(1, FontStyle::Regular);

	DrawContext context(Platform::video->drawSurface, 0, 0, Platform::video->screenWidth, Platform::video->screenHeight);
	uint8_t clearColour = Platform::video->colourScheme.pageColour;
	uint8_t textColour = Platform::video->colourScheme.textColour;

	Platform::input->HideMouse();
	context.surface->FillRect(context, contextMenuRect.x, contextMenuRect.y, contextMenuRect.width, contextMenuRect.height, clearColour);
	context.surface->HLine(context, contextMenuRect.x, contextMenuRect.y, contextMenuRect.width, textColour);
	context.surface->HLine(context, contextMenuRect.x, contextMenuRect.y + contextMenuRect.height - 1, contextMenuRect.width, textColour);
	context.surface->VLine(context, contextMenuRect.x, contextMenuRect.y + 1, contextMenuRect.height - 2, textColour);
	context.surface->VLine(context, contextMenuRect.x + contextMenuRect.width - 1, contextMenuRect.y + 1, contextMenuRect.height - 2, textColour);

	int rowY = contextMenuRect.y + 1;
	for (int n = 0; n < contextMenuRowCount; n++)
	{
		if (n == contextMenuSelected)
		{
			context.surface->FillRect(context, contextMenuRect.x + 1, rowY, contextMenuRect.width - 2, font->glyphHeight, textColour);
			context.surface->DrawString(context, font, ContextMenuLabel(n), contextMenuRect.x + 3, rowY, clearColour);
		}
		else
		{
			context.surface->DrawString(context, font, ContextMenuLabel(n), contextMenuRect.x + 3, rowY, textColour);
		}
		rowY += font->glyphHeight;
	}
	Platform::input->ShowMouse();
}

void AppInterface::DrawContextMenuRow(int row)
{
	if (!contextMenuActive || row < 0 || row >= contextMenuRowCount)
	{
		return;
	}

	Font* font = Assets.GetFont(1, FontStyle::Regular);

	DrawContext context(Platform::video->drawSurface,
		contextMenuRect.x + 1,
		contextMenuRect.y + 1 + row * font->glyphHeight,
		contextMenuRect.x + contextMenuRect.width - 1,
		contextMenuRect.y + 1 + (row + 1) * font->glyphHeight);
	uint8_t clearColour = Platform::video->colourScheme.pageColour;
	uint8_t textColour = Platform::video->colourScheme.textColour;
	int rowY = contextMenuRect.y + 1 + row * font->glyphHeight;

	Platform::input->HideMouse();
	if (row == contextMenuSelected)
	{
		context.surface->FillRect(context, contextMenuRect.x + 1, rowY, contextMenuRect.width - 2, font->glyphHeight, textColour);
		context.surface->DrawString(context, font, ContextMenuLabel(row), contextMenuRect.x + 3, rowY, clearColour);
	}
	else
	{
		context.surface->FillRect(context, contextMenuRect.x + 1, rowY, contextMenuRect.width - 2, font->glyphHeight, clearColour);
		context.surface->DrawString(context, font, ContextMenuLabel(row), contextMenuRect.x + 3, rowY, textColour);
	}
	Platform::input->ShowMouse();
}

int AppInterface::PickContextMenuAction(int mouseX, int mouseY)
{
	if (!contextMenuActive)
	{
		return -1;
	}
	if (mouseX < contextMenuRect.x || mouseY < contextMenuRect.y
		|| mouseX >= contextMenuRect.x + contextMenuRect.width
		|| mouseY >= contextMenuRect.y + contextMenuRect.height)
	{
		return -1;
	}

	Font* font = Assets.GetFont(1, FontStyle::Regular);
	int row = (mouseY - contextMenuRect.y - 1) / font->glyphHeight;
	if (row >= 0 && row < contextMenuRowCount)
	{
		return row;
	}
	return -1;
}

void AppInterface::SelectContextMenuRow(int row)
{
	int oldSelected = contextMenuSelected;
	contextMenuSelected = row;
	DrawContextMenuRow(oldSelected);
	DrawContextMenuRow(row);
	const char* url = ContextDownloadURL(contextMenuActions[row]);
	SetStatusMessage(url ? url : contextMenuText, StatusBarNode::HoverStatus);
}

bool AppInterface::HandleContextMenuKey(InputButtonCode keyPress)
{
	switch (keyPress)
	{
	case KEYCODE_ESCAPE:
		CloseContextMenu(true);
		return true;
	case KEYCODE_ARROW_UP:
	case KEYCODE_ARROW_LEFT:
		SelectContextMenuRow(contextMenuSelected ? contextMenuSelected - 1 : contextMenuRowCount - 1);
		return true;
	case KEYCODE_ARROW_DOWN:
	case KEYCODE_ARROW_RIGHT:
	case KEYCODE_TAB:
		SelectContextMenuRow(contextMenuSelected + 1 == contextMenuRowCount ? 0 : contextMenuSelected + 1);
		return true;
	case KEYCODE_ENTER:
	case KEYCODE_SPACE:
		ExecuteContextMenuAction(contextMenuSelected);
		return true;
	default:
		break;
	}
	return false;
}

void AppInterface::UpdateContextMenu(int mouseX, int mouseY, int buttons)
{
	int clickX, clickY;
	if ((buttons & 2) && !(oldButtons & 2))
	{
		CloseContextMenu(true);
		oldButtons = buttons;
		return;
	}

	int row = PickContextMenuAction(mouseX, mouseY);
	if (row >= 0 && row != contextMenuSelected && (mouseX != oldMouseX || mouseY != oldMouseY))
		SelectContextMenuRow(row);

	if (Platform::input->GetMouseButtonPress(clickX, clickY))
	{
		row = PickContextMenuAction(clickX, clickY);
		if (row >= 0)
		{
			ExecuteContextMenuAction(row);
		}
		else
		{
			CloseContextMenu(true);
		}
		return;
	}

	InputButtonCode keyPress;
	while (keyPress = Platform::input->GetKeyPress())
	{
		HandleContextMenuKey(keyPress);
		if (!contextMenuActive)
		{
			return;
		}
	}
}

void AppInterface::ExecuteContextMenuAction(int row)
{
	int action = contextMenuActions[row];
	Node* image = contextMenuImage;
	const char* url = ContextDownloadURL(action);
	MemoryDebugLog("CTX action=%s context=%s", ContextMenuLabel(row), contextMenuText);
	CloseContextMenu(true);

	switch (action)
	{
	case GoBack:
		app.PreviousPage();
		break;
	case GoForward:
		app.NextPage();
		break;
	case ShowImage:
		app.ShowImage(image);
		break;
	case DownloadImage:
	case DownloadLink:
	case DownloadPage:
		MemoryDebugLog("CTX download url=%s", url ? url : "");
		app.DownloadURL(url);
		break;
	case ToggleImages:
		App::config.loadImages = !App::config.loadImages;
		if (App::config.loadImages)
		{
			ImageDecoder::Allocate();
			SetStatusMessage("Images: ON", StatusBarNode::GeneralStatus);
			app.LoadImageNodeContent(app.page.GetRootNode());
		}
		else
		{
			SetStatusMessage("Images: OFF", StatusBarNode::GeneralStatus);
		}
		break;
	case ToggleJpeg:
		if (App::config.loadImages)
		{
			App::config.loadJpeg = !App::config.loadJpeg;
			SetStatusMessage(App::config.loadJpeg ? "JPEG: ON" : "JPEG: OFF", StatusBarNode::GeneralStatus);
			if (App::config.loadJpeg)
			{
				app.LoadImageNodeContent(app.page.GetRootNode());
			}
		}
		break;
	case ToggleJpegQuality:
		if (App::config.loadImages)
		{
			App::config.fastJpegPalette = !App::config.fastJpegPalette;
			SetStatusMessage(App::config.fastJpegPalette ? "JPEG best: OFF" : "JPEG best: ON", StatusBarNode::GeneralStatus);
		}
		break;
	default:
		break;
	}
}

bool AppInterface::IsOverNode(Node* node, int x, int y)
{
	if (!node)
	{
		return false;
	}
	if (IsInterfaceNode(node))
	{
		return node->IsPointInsideChildren(x, y);
	}
	else
	{
		if (x >= windowRect.x && y >= windowRect.y && x < windowRect.x + windowRect.width && y < windowRect.y + windowRect.height)
		{
			TransformScreenToPage(x, y);
			return node->IsPointInsideChildren(x, y);
		}
		return false;
	}
}

Node* AppInterface::PickNode(int x, int y)
{
	Node* interfaceNode = rootInterfaceNode->Handler().Pick(rootInterfaceNode, x, y);

	if (interfaceNode)
	{
		return interfaceNode;
	}

	if (x >= windowRect.x && y >= windowRect.y && x < windowRect.x + windowRect.width && y < windowRect.y + windowRect.height)
	{
		TransformScreenToPage(x, y);

		Node* activeDropDownNode = SelectNode::GetActiveDropDownNode();
		if (activeDropDownNode)
		{
			return activeDropDownNode;
		}

		Node* pageRootNode = app.page.GetRootNode();
		return pageRootNode->Handler().Pick(pageRootNode, x, y);
	}

	return nullptr;
}

void AppInterface::TransformScreenToPage(int& x, int& y)
{
	x -= windowRect.x - scrollPositionX;
	y -= windowRect.y - scrollPositionY;
}

bool AppInterface::HandleMiddleScroll(int mouseX, int mouseY, int buttons)
{
	bool middleLikePressed =
		(buttons & MOUSE_BUTTON_MIDDLE)
		|| ((buttons & MOUSE_BUTTON_CHORD) == MOUSE_BUTTON_CHORD);

	bool oldMiddleLikePressed =
		(oldButtons & MOUSE_BUTTON_MIDDLE)
		|| ((oldButtons & MOUSE_BUTTON_CHORD) == MOUSE_BUTTON_CHORD);

	if (!middleLikePressed)
	{
		middleScrollActive = false;
		return false;
	}

	if (contextMenuActive && !oldMiddleLikePressed)
	{
		CloseContextMenu(true);
		middleScrollActive = false;
		middleScrollLastY = mouseY;
		return true;
	}

	if (contextMenuActive)
	{
		return true;
	}

	if (!middleScrollActive)
	{
		if (mouseX < windowRect.x || mouseY < windowRect.y
			|| mouseX >= windowRect.x + windowRect.width
			|| mouseY >= windowRect.y + windowRect.height)
		{
			return true;
		}

		middleScrollActive = true;
		middleScrollLastY = mouseY;
		return true;
	}

	if (mouseY != middleScrollLastY)
	{
		int dy = mouseY - middleScrollLastY;
		ScrollRelative(dy);
		middleScrollLastY = mouseY;
	}

	return true;
}

void AppInterface::HandleClick(int mouseX, int mouseY)
{
	if (hoverNode)
	{
		if (!IsInterfaceNode(hoverNode))
		{
			TransformScreenToPage(mouseX, mouseY);
		}
		hoverNode->Handler().HandleEvent(hoverNode, Event(app, Event::MouseClick, mouseX, mouseY));
	}
	else if (focusedNode)
	{
		FocusNode(nullptr);
	}
}

void AppInterface::HandleDrag(int mouseX, int mouseY)
{
	if (focusedNode)
	{
		if (!IsInterfaceNode(hoverNode))
		{
			TransformScreenToPage(mouseX, mouseY);
		}

		focusedNode->Handler().HandleEvent(focusedNode, Event(app, Event::MouseDrag, mouseX, mouseY));
	}
}

void AppInterface::HandleRelease(int mouseX, int mouseY)
{
	if (focusedNode)
	{
		if (!IsInterfaceNode(hoverNode))
		{
			TransformScreenToPage(mouseX, mouseY);
		}

		focusedNode->Handler().HandleEvent(focusedNode, Event(app, Event::MouseRelease, mouseX, mouseY));
	}
}

void AppInterface::UpdateAddressBar(const URL& url)
{
	addressBarURL = url;
	addressBarNode->Redraw();

	jumpTagName = strstr(url.url, "#");
}

void AppInterface::UpdatePageScrollBar()
{
	int maxScrollHeight = app.pageRenderer.GetVisiblePageHeight() - app.ui.windowRect.height;
	if (maxScrollHeight < 0)
		maxScrollHeight = 0;
	scrollBarNode->scrollPosition = scrollPositionY;
	scrollBarNode->maxScroll = maxScrollHeight;
	scrollBarNode->Redraw();
}

void AppInterface::GenerateInterfaceNodes()
{
	MemoryDebugLog("BOOT ui nodes root begin");
	Allocator& allocator = MemoryManager::interfaceAllocator;
	ElementStyle rootInterfaceStyle;
	rootInterfaceStyle.alignment = ElementAlignment::Left;
	rootInterfaceStyle.fontSize = 1;
	rootInterfaceStyle.fontStyle = FontStyle::Regular;
	rootInterfaceStyle.fontColour = Platform::video->colourScheme.textColour;

	rootInterfaceNode = SectionElement::Construct(allocator, SectionElement::Interface);
	rootInterfaceNode->SetStyle(rootInterfaceStyle);
	MemoryDebugLog("BOOT ui nodes root done root=%p", rootInterfaceNode);

	Font* interfaceFont = Assets.GetFont(1, FontStyle::Regular);
	Font* smallInterfaceFont = Assets.GetFont(0, FontStyle::Regular);
	MemoryDebugLog("BOOT ui nodes fonts done font=%p small=%p", interfaceFont, smallInterfaceFont);

	{
		MemoryDebugLog("BOOT ui nodes title begin");
		titleBuffer[0] = '\0';
		titleNode = allocator.Alloc<TextElement::Data>(MemBlockHandle (titleBuffer));
		titleNode->anchor.Clear();
		titleNode->size.x = Platform::video->screenWidth;
		titleNode->size.y = interfaceFont->glyphHeight;
		titleNode->styleHandle = rootInterfaceNode->styleHandle;
		rootInterfaceNode->AddChild(titleNode);
		MemoryDebugLog("BOOT ui nodes title done node=%p", titleNode);
	}

	MemoryDebugLog("BOOT ui nodes buttons begin");
	backButtonNode = ButtonNode::Construct(allocator, " < ", OnBackButtonPressed);
	backButtonNode->styleHandle = rootInterfaceNode->styleHandle;
	backButtonNode->size = ButtonNode::CalculateSize(backButtonNode);
	backButtonNode->anchor.x = 1;
	backButtonNode->anchor.y = titleNode->size.y;
	rootInterfaceNode->AddChild(backButtonNode);

	forwardButtonNode = ButtonNode::Construct(allocator, " > ", OnForwardButtonPressed);
	forwardButtonNode->styleHandle = rootInterfaceNode->styleHandle;
	forwardButtonNode->size = ButtonNode::CalculateSize(forwardButtonNode);
	forwardButtonNode->anchor.x = backButtonNode->anchor.x + backButtonNode->size.x + 2;
	forwardButtonNode->anchor.y = titleNode->size.y;
	rootInterfaceNode->AddChild(forwardButtonNode);
	MemoryDebugLog("BOOT ui nodes buttons done back=%p forward=%p", backButtonNode, forwardButtonNode);

	MemoryDebugLog("BOOT ui nodes address begin");
	addressBarNode = TextFieldNode::Construct(allocator, addressBarURL.url, MAX_URL_LENGTH - 1, OnAddressBarSubmit);
	addressBarNode->styleHandle = rootInterfaceNode->styleHandle;
	addressBarNode->anchor.x = forwardButtonNode->anchor.x + forwardButtonNode->size.x + 2;
	addressBarNode->anchor.y = titleNode->size.y;
	addressBarNode->size.x = Platform::video->screenWidth - addressBarNode->anchor.x - 1;
	addressBarNode->size.y = backButtonNode->size.y;
	rootInterfaceNode->AddChild(addressBarNode);
	MemoryDebugLog("BOOT ui nodes address done node=%p", addressBarNode);

	MemoryDebugLog("BOOT ui nodes status begin");
	statusBarNode = StatusBarNode::Construct(allocator);
	statusBarNode->size.x = Platform::video->screenWidth;
	statusBarNode->size.y = smallInterfaceFont->glyphHeight + 2;
	statusBarNode->anchor.x = 0;
	statusBarNode->anchor.y = Platform::video->screenHeight - statusBarNode->size.y;
	rootInterfaceNode->AddChild(statusBarNode);

	ElementStyle statusBarStyle = rootInterfaceStyle;
	statusBarStyle.fontSize = 0;
	statusBarNode->SetStyle(statusBarStyle);
	MemoryDebugLog("BOOT ui nodes status done node=%p", statusBarNode);

	MemoryDebugLog("BOOT ui nodes scrollbar begin");
	scrollBarNode = ScrollBarNode::Construct(allocator, scrollPositionY, app.page.pageHeight, OnScrollBarMoved);
	scrollBarNode->styleHandle = rootInterfaceNode->styleHandle;
	scrollBarNode->anchor.y = backButtonNode->anchor.y + backButtonNode->size.y + 2;
	scrollBarNode->size.x = 16;
	scrollBarNode->size.y = Platform::video->screenHeight - scrollBarNode->anchor.y - statusBarNode->size.y;
	scrollBarNode->anchor.x = Platform::video->screenWidth - scrollBarNode->size.x;
	rootInterfaceNode->AddChild(scrollBarNode);
	MemoryDebugLog("BOOT ui nodes scrollbar done node=%p", scrollBarNode);

	windowRect.x = 0;
	windowRect.y = backButtonNode->anchor.y + backButtonNode->size.y + 2;
	windowRect.width = Platform::video->screenWidth - scrollBarNode->size.x;
	windowRect.height = Platform::video->screenHeight - windowRect.y - statusBarNode->size.y;

	pageHeightForDimensionScaling = windowRect.height;

	MemoryDebugLog("BOOT ui nodes mark styles begin");
	StylePool::Get().MarkInterfaceStylesComplete();
	MemoryDebugLog("BOOT ui nodes mark styles done");

	MemoryDebugLog("BOOT ui nodes mark layout begin");
	for (Node* node = rootInterfaceNode; node; node = node->GetNextInTree())
	{
		node->isLayoutComplete = true;
	}
	MemoryDebugLog("BOOT ui nodes mark layout done");
}

void AppInterface::DrawInterfaceNodes(DrawContext& context, bool clearScreen)
{
	MemoryDebugLog("BOOT ui draw hide mouse begin");
	Platform::input->HideMouse();
	if (clearScreen)
	{
		MemoryDebugLog("BOOT ui draw clear begin");
		Platform::video->drawSurface->Clear();
	}

	MemoryDebugLog("BOOT ui draw nodes begin");
	app.pageRenderer.DrawAll(context, rootInterfaceNode);
	MemoryDebugLog("BOOT ui draw nodes done");

	uint8_t dividerColour = Platform::video->colourScheme.textColour;
	MemoryDebugLog("BOOT ui draw divider begin");
	context.surface->HLine(context, 0, windowRect.y - 1, Platform::video->screenWidth, dividerColour);
	MemoryDebugLog("BOOT ui draw show mouse begin");
	Platform::input->ShowMouse();
	MemoryDebugLog("BOOT ui draw done");
}

void AppInterface::SetTitle(const char* title)
{
	strncpy(titleBuffer, title, MAX_TITLE_LENGTH);
	titleBuffer[MAX_TITLE_LENGTH - 1] = '\0';
	Font* font = titleNode->GetStyleFont();
	int titleWidth = font->CalculateWidth(titleBuffer, titleNode->GetStyle().fontStyle);
	titleNode->anchor.x = Platform::video->screenWidth / 2 - titleWidth / 2;
	if (titleNode->anchor.x < 0)
	{
		titleNode->anchor.x = 0;
	}

	DrawContext context(Platform::video->drawSurface, 0, 0, Platform::video->screenWidth, Platform::video->screenHeight);
	Platform::input->HideMouse();
	uint8_t fillColour = Platform::video->colourScheme.pageColour;
	context.surface->FillRect(context, 0, titleNode->anchor.y, Platform::video->screenWidth, titleNode->size.y, fillColour);
	titleNode->Handler().Draw(context, titleNode);
	Platform::input->ShowMouse();
}

bool AppInterface::IsInterfaceNode(Node* node)
{
	return node == rootInterfaceNode || (node && node->parent == rootInterfaceNode);
}

bool AppInterface::FocusNode(Node* node)
{
	if (node != focusedNode)
	{
		if (focusedNode)
		{
			focusedNode->Handler().HandleEvent(focusedNode, Event(app, Event::Unfocus));
		}

		focusedNode = node;

		if (focusedNode)
		{
			if (!focusedNode->Handler().HandleEvent(focusedNode, Event(app, Event::Focus)))
			{
				focusedNode = nullptr;
				return false;
			}
		}
	}

	return true;
}

void AppInterface::OnBackButtonPressed(Node* node)
{
	App::Get().PreviousPage();
}

void AppInterface::OnForwardButtonPressed(Node* node)
{
	App::Get().NextPage();
}

void AppInterface::OnAddressBarSubmit(Node* node)
{
	App& app = App::Get();
	TextFieldNode::Data* data = static_cast<TextFieldNode::Data*>(node);
	app.OpenURL(HTTPRequest::Get, data->buffer);
	app.ui.FocusNode(nullptr);
}

void AppInterface::SetStatusMessage(const char* message, StatusBarNode::StatusType type)
{
	if (message)
	{
		StatusBarNode::SetStatus(statusBarNode, message, type);
	}
	else ClearStatusMessage(type);
}

void AppInterface::ClearStatusMessage(StatusBarNode::StatusType type)
{
	StatusBarNode::SetStatus(statusBarNode, "", type);
}

void AppInterface::UpdateStatusBarNetwork()
{
	StatusBarNode::UpdateNetworkStatus(statusBarNode);
}

void AppInterface::ScrollRelative(int delta)
{
	int oldScrollPositionY = scrollPositionY;

	scrollPositionY += delta;
	if (scrollPositionY < 0)
		scrollPositionY = 0;

	int maxScrollY = app.pageRenderer.GetVisiblePageHeight() - windowRect.height;
	if (maxScrollY < 0)
		maxScrollY = 0;

	if (scrollPositionY > maxScrollY)
	{
		scrollPositionY = maxScrollY;
	}

	delta = scrollPositionY - oldScrollPositionY;

	UpdatePageScrollBar();

	app.pageRenderer.OnPageScroll(delta);
}

void AppInterface::ScrollAbsolute(int position)
{
	int delta = position - scrollPositionY;
	if (delta)
	{
		ScrollRelative(delta);
	}
}

void AppInterface::CycleNodes(int direction)
{
	Node* node = focusedNode;

	if (!node)
	{
		node = app.page.GetRootNode();
	}

	bool isFocusedNodeVisible = false;
	if (focusedNode)
	{
		Rect nodeRect;
		node->CalculateEncapsulatingRect(nodeRect);
		bool offPage = (nodeRect.y + nodeRect.height < scrollPositionY || nodeRect.y > scrollPositionY + windowRect.height);
		isFocusedNodeVisible = !offPage;
		if (!isFocusedNodeVisible)
			node = app.page.GetRootNode();
	}

	if (node)
	{
		if (!IsInterfaceNode(node))
		{
			while (node)
			{
				if (direction > 0)
				{
					node = node->GetNextInTree();
				}
				else
				{
					node = node->GetPreviousInTree();
				}

				if (node && node->Handler().CanPick(node))
				{
					Rect nodeRect;
					node->CalculateEncapsulatingRect(nodeRect);

					if (!isFocusedNodeVisible && (nodeRect.y + nodeRect.height < scrollPositionY || nodeRect.y > scrollPositionY + windowRect.height))
					{
						// Not visible on page and we haven't selected anything yet, try find something else to focus on
						continue;
					}

					int scrollTarget = scrollPositionY;
					if (nodeRect.y < scrollPositionY)
					{
						scrollTarget = nodeRect.y;
					}
					else if (nodeRect.y + nodeRect.height > scrollPositionY + windowRect.height)
					{
						scrollTarget = nodeRect.y + nodeRect.height - windowRect.height;
					}

					if (scrollTarget != scrollPositionY)
					{
						FocusNode(nullptr);
						ScrollAbsolute(scrollTarget);
					}
					
					if(FocusNode(node))
						return;
				}
			}
		}
	}

	FocusNode(nullptr);
}

void AppInterface::OnScrollBarMoved(Node* node)
{
	ScrollBarNode::Data* data = static_cast<ScrollBarNode::Data*>(node);
	AppInterface& ui = App::Get().ui;
	ui.ScrollRelative(data->scrollPosition - ui.scrollPositionY);
}

void AppInterface::ToggleStatusAndTitleBar()
{
	int upperShift = titleNode->size.y;
	int lowerShift = statusBarNode->size.y;


	if (titleNode->anchor.y < 0)
	{
		upperShift = -upperShift;
		lowerShift = -lowerShift;
	}

	titleNode->anchor.y -= upperShift;
	windowRect.y -= upperShift;
	windowRect.height += upperShift;
	backButtonNode->anchor.y -= upperShift;
	forwardButtonNode->anchor.y -= upperShift;
	addressBarNode->anchor.y -= upperShift;
	scrollBarNode->anchor.y -= upperShift;
	scrollBarNode->size.y += upperShift;
	statusBarNode->anchor.y += lowerShift;
	scrollBarNode->size.y += lowerShift;
	windowRect.height += lowerShift;

	Platform::input->HideMouse();
	DrawContext context(Platform::video->drawSurface, 0, 0, Platform::video->screenWidth, Platform::video->screenHeight);
	context.surface->FillRect(context, 0, 0, Platform::video->screenWidth, Platform::video->screenHeight, Platform::video->colourScheme.pageColour);
	DrawInterfaceNodes(context);
	app.pageRenderer.RefreshAll();
	Platform::input->ShowMouse();
}
