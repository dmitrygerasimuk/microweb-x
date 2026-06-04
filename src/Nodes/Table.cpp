#include <stdio.h>
#include "../Layout.h"
#include "../Memory/Memory.h"
#include "../Draw/Surface.h"
#include "../VidModes.h"
#include "Table.h"

/*
 * Table layout generation is done in 2 passes:
 * 1) Each cell has its content generated with the maximum available width to
 *    work out the preferred size
 * 2) Column and row dimensions are calculated based on preferred sizes
 */

#define MAX_TABLE_ROWS 256
#define MAX_TABLE_COLUMNS 32
#define MAX_TABLE_CELLS 2048
#define MAX_TABLE_ALLOC_SIZE 65500L

static int ClampSpan(int span)
{
	if (span < 1)
	{
		return 1;
	}
	return span;
}

static int ClampCellColumnSpan(TableNode::Data* tableData, TableCellNode::Data* cell)
{
	if (!tableData || !cell)
	{
		return 0;
	}

	if (cell->columnIndex < 0 || cell->columnIndex >= tableData->numColumns)
	{
		return 0;
	}

	int span = ClampSpan(cell->columnSpan);

	if (cell->columnIndex + span > tableData->numColumns)
	{
		span = tableData->numColumns - cell->columnIndex;
	}

	if (span < 1)
	{
		return 0;
	}

	return span;
}

static bool HasWiderFixedWidthNestedTable(Node* tableNode, int width)
{
	for (Node* node = tableNode->firstChild.Get(); node && node->IsChildOf(tableNode); node = node->GetNextInTree())
	{
		if (node->type == Node::Table)
		{
			TableNode::Data* nestedTable = static_cast<TableNode::Data*>(node);

			if (nestedTable->explicitWidth.IsSet()
				&& !nestedTable->explicitWidth.IsPercentage()
				&& node->size.x > width)
			{
				return true;
			}
		}
	}

	return false;
}

static void FinishBrokenTableLayout(Layout& layout, Node* node, TableNode::Data* data)
{
	if (data)
	{
		data->state = TableNode::Data::FinishedLayout;
	}

	if (node)
	{
		node->size.x = 0;
		node->size.y = 0;
	}

	if (layout.tableDepth > 0)
	{
		layout.tableDepth--;
	}

	layout.BreakNewLine();
}

TableNode::Data* TableNode::Construct(Allocator& allocator)
{
	TableNode::Data* data = allocator.Alloc<TableNode::Data>();
	if (data)
	{
		data->cellPadding = 2;
		data->cellSpacing = 2;
		return data;
	}
	return nullptr;
}

void TableNode::Draw(DrawContext& context, Node* node)
{
	TableNode::Data* data = static_cast<TableNode::Data*>(node);

	int x = node->anchor.x;
	int y = node->anchor.y;
	int w = node->size.x;
	int h = node->size.y;
	bool needsFill = data->bgColour != TRANSPARENT_COLOUR_VALUE && context.surface->format != DrawSurface::Format_1BPP;

	if (w <= 0 || h <= 0)
	{
		return;
	}

	if (data->border)
	{
		uint8_t borderColour = Platform::video->colourScheme.textColour;
		context.surface->HLine(context, x, y, w, borderColour);
		context.surface->HLine(context, x, y + h - 1, w, borderColour);

		if (h > 2)
		{
			context.surface->VLine(context, x, y + 1, h - 2, borderColour);
			context.surface->VLine(context, x + w - 1, y + 1, h - 2, borderColour);
		}

		if (needsFill && w > 2 && h > 2)
		{
			context.surface->FillRect(context, x + 1, y + 1, w - 2, h - 2, data->bgColour);
		}
	}
	else if (needsFill)
	{
		context.surface->FillRect(context, x, y, w, h, data->bgColour);
	}
}

void TableNode::BeginLayoutContext(Layout& layout, Node* node)
{
	TableNode::Data* data = static_cast<TableNode::Data*>(node);

	layout.BreakNewLine();
	layout.tableDepth++;
	layout.PushCursor();
	layout.PushLayout();

	node->anchor = layout.Cursor();
	int availableWidth = layout.AvailableWidth();

	if (data->state == Data::FinishedLayout)
	{
		//if (availableWidth != data->lastAvailableWidth)
		{
			data->state = Data::GeneratingLayout;
		}
	}

	data->lastAvailableWidth = availableWidth;

	if (!data->IsGeneratingLayout())
	{
		layout.PadHorizontal(data->cellSpacing, data->cellSpacing);
		if (data->numRows > 0)
		{
			layout.PadVertical(data->cellSpacing);
		}
	}
}

void TableNode::EndLayoutContext(Layout& layout, Node* node)
{
	TableNode::Data* data = static_cast<TableNode::Data*>(node);

	layout.PopLayout();
	layout.PopCursor();

	if (data->IsGeneratingLayout())
	{
		if (!data->HasGeneratedCellGrid())
		{
			// Calculate number of rows and columns
			data->numRows = data->numColumns = 0;

			for (TableRowNode::Data* row = data->firstRow; row; row = row->nextRow)
			{
				int columnCount = 0;

				for (TableCellNode::Data* cell = row->firstCell; cell; cell = cell->nextCell)
				{
					columnCount += ClampSpan(cell->columnSpan);

					if (columnCount > MAX_TABLE_COLUMNS)
					{
						columnCount = MAX_TABLE_COLUMNS;
						break;
					}
				}

				data->numRows++;

				if (columnCount > data->numColumns)
				{
					data->numColumns = columnCount;
				}

				if (data->numRows > MAX_TABLE_ROWS)
				{
					break;
				}
			}

			if (data->numRows <= 0 || data->numColumns <= 0)
			{
				FinishBrokenTableLayout(layout, node, data);
				return;
			}

			if (data->numRows > MAX_TABLE_ROWS)
			{
				data->numRows = MAX_TABLE_ROWS;
			}

			if (data->numColumns > MAX_TABLE_COLUMNS)
			{
				data->numColumns = MAX_TABLE_COLUMNS;
			}

			long cellCount = (long)data->numRows * (long)data->numColumns;

			if (cellCount <= 0 || cellCount > MAX_TABLE_CELLS)
			{
				FinishBrokenTableLayout(layout, node, data);
				return;
			}

			long cellsSize = cellCount * (long)sizeof(TableCellNode::Data*);
			long columnsSize = (long)data->numColumns * (long)sizeof(TableNode::Data::ColumnInfo);

			if (cellsSize <= 0 || cellsSize > MAX_TABLE_ALLOC_SIZE ||
				columnsSize <= 0 || columnsSize > MAX_TABLE_ALLOC_SIZE)
			{
				FinishBrokenTableLayout(layout, node, data);
				return;
			}

			if (!data->cells)
			{
				data->cells = (TableCellNode::Data**)MemoryManager::pageAllocator.Allocate((size_t)cellsSize);
			}

			if (!data->columns)
			{
				data->columns = (TableNode::Data::ColumnInfo*)MemoryManager::pageAllocator.Allocate((size_t)columnsSize);
			}

			if (!data->cells || !data->columns)
			{
				FinishBrokenTableLayout(layout, node, data);
				return;
			}

			for (long n = 0; n < cellCount; n++)
			{
				data->cells[n] = nullptr;
			}

			// Fill a grid array with pointers to cells
			int rowIndex = 0;
			for (TableRowNode::Data* row = data->firstRow; row && rowIndex < data->numRows; row = row->nextRow)
			{
				int columnIndex = 0;

				for (TableCellNode::Data* cell = row->firstCell; cell; cell = cell->nextCell)
				{
					while (columnIndex < data->numColumns && data->cells[rowIndex * data->numColumns + columnIndex])
					{
						columnIndex++;
					}

					if (columnIndex >= data->numColumns)
					{
						break;
					}

					int rowSpan = ClampSpan(cell->rowSpan);
					int columnSpan = ClampSpan(cell->columnSpan);

					if (columnSpan > data->numColumns - columnIndex)
					{
						columnSpan = data->numColumns - columnIndex;
					}

					if (rowSpan > data->numRows - rowIndex)
					{
						rowSpan = data->numRows - rowIndex;
					}

					if (rowSpan < 1 || columnSpan < 1)
					{
						continue;
					}

					for (int j = 0; j < rowSpan; j++)
					{
						for (int i = 0; i < columnSpan; i++)
						{
							data->cells[(rowIndex + j) * data->numColumns + columnIndex + i] = cell;
						}
					}

					cell->columnIndex = columnIndex;
					cell->rowIndex = rowIndex;
					cell->columnSpan = columnSpan;
					cell->rowSpan = rowSpan;

					columnIndex += columnSpan;
				}

				rowIndex++;
			}
		}

		int minCellWidth = 16;

		for (int n = 0; n < data->numColumns; n++)
		{
			data->columns[n].Clear();
			//data->columns[n].preferredWidth = minCellWidth;
		}

		// Cull unused columns.
		// A column is used not only when a cell starts there, but also when it is covered by colspan.
		for (int n = data->numColumns - 1; n >= 0; n--)
		{
			bool isUsed = false;

			for (TableRowNode::Data* row = data->firstRow; row && !isUsed; row = row->nextRow)
			{
				for (TableCellNode::Data* cell = row->firstCell; cell && !isUsed; cell = cell->nextCell)
				{
					int span = ClampSpan(cell->columnSpan);

					if (cell->columnIndex <= n && n < cell->columnIndex + span)
					{
						isUsed = true;
					}
				}
			}

			if (isUsed)
			{
				break;
			}
			else
			{
				data->numColumns--;
			}
		}

		if (data->numColumns <= 0 || data->numRows <= 0)
		{
			FinishBrokenTableLayout(layout, node, data);
			return;
		}

		int availableTableWidth = layout.MaxAvailableWidth();
		if (availableTableWidth < 0)
		{
			availableTableWidth = 0;
		}

		int requestedTableWidth = data->explicitWidth.IsSet() ? layout.CalculateWidth(data->explicitWidth) : 0;
		bool percentageMayGrow = data->explicitWidth.IsPercentage()
			&& HasWiderFixedWidthNestedTable(node, requestedTableWidth);
		int maxConstrainedTableWidth = availableTableWidth;
		if (data->explicitWidth.IsSet() && !percentageMayGrow)
		{
			maxConstrainedTableWidth = requestedTableWidth;

			if (maxConstrainedTableWidth < 0)
			{
				maxConstrainedTableWidth = 0;
			}
			if (maxConstrainedTableWidth > availableTableWidth)
			{
				maxConstrainedTableWidth = availableTableWidth;
			}
		}

		// Find out preferred column widths in two passes:
		// - First pass, check with cells of column span = 1
		// - Second pass for cells of column span > 1
		for (int pass = 0; pass < 2; pass++)
		{
			for (TableRowNode::Data* row = data->firstRow; row; row = row->nextRow)
			{
				for (TableCellNode::Data* cell = row->firstCell; cell; cell = cell->nextCell)
				{
					int span = ClampCellColumnSpan(data, cell);

					if (!span)
					{
						continue;
					}

					if (pass == 0 && span > 1)
					{
						continue;
					}
					if (pass == 1 && span == 1)
					{
						continue;
					}

					int preferredWidth = (2 * data->cellPadding + cell->size.x);
					int explicitWidth = 0;
					int explicitWidthPercentage = 0;

					if (preferredWidth < 0)
					{
						preferredWidth = 0;
					}

					if (cell->explicitWidth.IsSet())
					{
						if (cell->explicitWidth.IsPercentage())
						{
							explicitWidthPercentage = cell->explicitWidth.Value();

							if (explicitWidthPercentage < 0)
							{
								explicitWidthPercentage = 0;
							}
							if (explicitWidthPercentage > 100)
							{
								explicitWidthPercentage = 100;
							}
						}
						else
						{
							explicitWidth = ((long)cell->explicitWidth.Value() * Platform::video->GetVideoModeInfo()->zoom) / 100;

							if (explicitWidth < 0)
							{
								explicitWidth = 0;
							}
						}
					}

					if (preferredWidth > maxConstrainedTableWidth)
					{
						preferredWidth = maxConstrainedTableWidth;
					}
					if (explicitWidth > maxConstrainedTableWidth)
					{
						explicitWidth = maxConstrainedTableWidth;
					}

					if (pass == 0)
					{
						if (data->columns[cell->columnIndex].preferredWidth < preferredWidth)
						{
							data->columns[cell->columnIndex].preferredWidth = preferredWidth;
						}
						if (data->columns[cell->columnIndex].explicitWidthPercentage < explicitWidthPercentage)
						{
							data->columns[cell->columnIndex].explicitWidthPercentage = explicitWidthPercentage;
						}
						if (data->columns[cell->columnIndex].explicitWidthPixels < explicitWidth)
						{
							data->columns[cell->columnIndex].explicitWidthPixels = explicitWidth;
						}
					}
					else
					{
						int columnsPreferredWidth = data->cellSpacing * (span - 1);
						int columnsExplicitWidthPercentage = 0;
						int columnsExplicitWidthPixels = 0;

						for (int i = 0; i < span; i++)
						{
							columnsPreferredWidth += data->columns[cell->columnIndex + i].preferredWidth;
							columnsExplicitWidthPercentage += data->columns[cell->columnIndex + i].explicitWidthPercentage;
							columnsExplicitWidthPixels += data->columns[cell->columnIndex + i].explicitWidthPixels;
						}

						if (columnsPreferredWidth < preferredWidth)
						{
							int add = (preferredWidth - columnsPreferredWidth + span - 1) / span;

							for (int i = 0; i < span; i++)
							{
								data->columns[cell->columnIndex + i].preferredWidth += add;
							}
						}

						if (columnsExplicitWidthPercentage < explicitWidthPercentage)
						{
							int add = (explicitWidthPercentage - columnsExplicitWidthPercentage + span - 1) / span;

							for (int i = 0; i < span; i++)
							{
								data->columns[cell->columnIndex + i].explicitWidthPercentage += add;

								if (data->columns[cell->columnIndex + i].explicitWidthPercentage > 100)
								{
									data->columns[cell->columnIndex + i].explicitWidthPercentage = 100;
								}
							}
						}

						if (columnsExplicitWidthPixels < explicitWidth)
						{
							int add = (explicitWidth - columnsExplicitWidthPixels + span - 1) / span;

							for (int i = 0; i < span; i++)
							{
								data->columns[cell->columnIndex + i].explicitWidthPixels += add;
							}
						}
					}
				}
			}
		}

		data->totalWidth = 0;
		int totalCellSpacing = (data->numColumns + 1) * data->cellSpacing;
		int naturalTableWidth = 0;

		if (!data->explicitWidth.IsSet() || percentageMayGrow)
		{
			// A percentage table may grow only for wider fixed nested tables.
			int totalPreferredWidth = 0;
			int maxAvailableWidthForCells = layout.MaxAvailableWidth() - totalCellSpacing;
			int widthRemaining = maxAvailableWidthForCells;

			if (maxAvailableWidthForCells < 0)
			{
				maxAvailableWidthForCells = 0;
				widthRemaining = 0;
			}

			for (int i = 0; i < data->numColumns; i++)
			{
				if (data->columns[i].explicitWidthPixels)
				{
					data->columns[i].calculatedWidth = data->columns[i].explicitWidthPixels;
				}
				else if (data->columns[i].explicitWidthPercentage)
				{
					data->columns[i].calculatedWidth = 0;
				}
				else
				{
					data->columns[i].calculatedWidth = data->columns[i].preferredWidth;
				}

				if (data->columns[i].calculatedWidth < 0)
				{
					data->columns[i].calculatedWidth = 0;
				}

				totalPreferredWidth += data->columns[i].calculatedWidth;
			}

			// Enforce percentage constraints.
			// For tables without explicit width this old code estimates a natural table width.
			for (int it = 0; it < data->numColumns; it++)
			{
				bool changesMade = false;

				for (int i = 0; i < data->numColumns; i++)
				{
					if (data->columns[i].explicitWidthPercentage)
					{
						int desiredWidth = (data->columns[i].explicitWidthPercentage * totalPreferredWidth) / 100;

						if (desiredWidth != data->columns[i].calculatedWidth)
						{
							totalPreferredWidth -= data->columns[i].calculatedWidth;

							long z = data->columns[i].explicitWidthPercentage;

							if (z >= 100)
							{
								data->columns[i].calculatedWidth = totalPreferredWidth;
							}
							else
							{
								data->columns[i].calculatedWidth = (z * totalPreferredWidth) / (100 - z);
							}

							if (data->columns[i].calculatedWidth < 0)
							{
								data->columns[i].calculatedWidth = 0;
							}

							totalPreferredWidth += data->columns[i].calculatedWidth;
							changesMade = true;
						}
					}
				}

				if (!changesMade)
				{
					break;
				}
			}

			naturalTableWidth = totalPreferredWidth + totalCellSpacing;

			if (totalPreferredWidth <= maxAvailableWidthForCells)
			{
				data->totalWidth = naturalTableWidth;
				node->size.x = data->totalWidth;
			}
		}

		if (data->explicitWidth.IsSet() || !data->totalWidth)
		{
			// Generate widths for columns based on a given table width
			if (data->explicitWidth.IsSet())
			{
				data->totalWidth = requestedTableWidth;

				if (percentageMayGrow && naturalTableWidth > data->totalWidth)
				{
					data->totalWidth = naturalTableWidth;
				}
			}
			else
			{
				data->totalWidth = availableTableWidth;
			}

			if (data->totalWidth < 0)
			{
				data->totalWidth = 0;
			}
			if (data->totalWidth > availableTableWidth)
			{
				data->totalWidth = availableTableWidth;
			}

			node->size.x = data->totalWidth;

			int maxAvailableWidthForCells = node->size.x - totalCellSpacing;
			int widthRemaining = maxAvailableWidthForCells;
			int totalUnsetWidth = 0;
			int minUnsetWidth = 0;
			minCellWidth = data->numColumns ? data->totalWidth / (data->numColumns * 2) : 0;

			if (minCellWidth < 0)
			{
				minCellWidth = 0;
			}

			if (maxAvailableWidthForCells < 0)
			{
				maxAvailableWidthForCells = 0;
				widthRemaining = 0;
			}

			// First pass allocate widths to explicit pixel widths.
			// Percentage widths are handled after fixed pixel columns have been removed.
			// This is important for old table layouts like:
			//
			//   <td width=211>...</td>
			//   <td width=100%>...</td>
			//   <td width=214>...</td>
			//
			// In this case width=100% means "take the remaining flexible space",
			// not "take the full table width".
			int totalPercent = 0;
			int percentColumns = 0;

			for (int i = 0; i < data->numColumns; i++)
			{
				if (data->columns[i].explicitWidthPixels)
				{
					data->columns[i].calculatedWidth = data->columns[i].explicitWidthPixels;
				}
				else
				{
					data->columns[i].calculatedWidth = 0;
				}

				if (data->columns[i].calculatedWidth < 0)
				{
					data->columns[i].calculatedWidth = 0;
				}

				if (data->columns[i].calculatedWidth)
				{
					widthRemaining -= data->columns[i].calculatedWidth;
				}
				else if (data->columns[i].explicitWidthPercentage)
				{
					totalPercent += data->columns[i].explicitWidthPercentage;
					percentColumns++;
				}
				else
				{
					totalUnsetWidth += data->columns[i].preferredWidth;

					if (data->columns[i].preferredWidth)
					{
						minUnsetWidth += minCellWidth;
					}
				}
			}

			if (widthRemaining < 0)
			{
				widthRemaining = 0;
			}

			// Second pass allocate percentage widths from the remaining space,
			// not from maxAvailableWidthForCells.
			if (percentColumns && widthRemaining > 0)
			{
				int percentBase = widthRemaining;
				int percentUsed = 0;

				for (int i = 0; i < data->numColumns; i++)
				{
					if (data->columns[i].explicitWidthPercentage && !data->columns[i].calculatedWidth)
					{
						int calculatedWidth;

						if (totalPercent >= 100)
						{
							calculatedWidth = ((long)percentBase * data->columns[i].explicitWidthPercentage) / totalPercent;
						}
						else
						{
							calculatedWidth = ((long)percentBase * data->columns[i].explicitWidthPercentage) / 100;
						}

						if (calculatedWidth < data->columns[i].preferredWidth &&
							data->columns[i].preferredWidth < percentBase)
						{
							calculatedWidth = data->columns[i].preferredWidth;
						}

						if (calculatedWidth < 0)
						{
							calculatedWidth = 0;
						}

						data->columns[i].calculatedWidth = calculatedWidth;
						percentUsed += calculatedWidth;
					}
				}

				widthRemaining -= percentUsed;
				if (widthRemaining < 0)
				{
					widthRemaining = 0;
				}
			}

			int totalCellsWidth = 0;

			if (widthRemaining < minUnsetWidth)
			{
				int widthForSetCells = maxAvailableWidthForCells - minUnsetWidth;
				int totalSetWidth = maxAvailableWidthForCells - widthRemaining;

				if (widthForSetCells < 0)
				{
					widthForSetCells = 0;
				}
				if (totalSetWidth <= 0)
				{
					totalSetWidth = 1;
				}

				// Explicit cell widths too large to fit in table, readjust
				for (int i = 0; i < data->numColumns; i++)
				{
					if (!data->columns[i].calculatedWidth)
					{
						if (data->columns[i].preferredWidth)
						{
							data->columns[i].calculatedWidth = minCellWidth;
						}
					}
					else if (RESCALE_TO_FIT_SCREEN_WIDTH)
					{
						data->columns[i].calculatedWidth = ((long)widthForSetCells * data->columns[i].calculatedWidth) / totalSetWidth;
					}

					if (data->columns[i].calculatedWidth < 0)
					{
						data->columns[i].calculatedWidth = 0;
					}

					totalCellsWidth += data->columns[i].calculatedWidth;
				}
			}
			else
			{
				for (int i = 0; i < data->numColumns; i++)
				{
					if (!data->columns[i].calculatedWidth && totalUnsetWidth)
					{
						data->columns[i].calculatedWidth = ((long)widthRemaining * data->columns[i].preferredWidth) / totalUnsetWidth;
					}

					if (data->columns[i].calculatedWidth < 0)
					{
						data->columns[i].calculatedWidth = 0;
					}

					totalCellsWidth += data->columns[i].calculatedWidth;
				}
			}

			if (RESCALE_TO_FIT_SCREEN_WIDTH && totalCellsWidth > maxAvailableWidthForCells && totalCellsWidth > 0)
			{
				int originalTotalCellsWidth = totalCellsWidth;
				totalCellsWidth = 0;

				for (int i = 0; i < data->numColumns; i++)
				{
					data->columns[i].calculatedWidth = ((long)maxAvailableWidthForCells * data->columns[i].calculatedWidth) / originalTotalCellsWidth;
					totalCellsWidth += data->columns[i].calculatedWidth;
				}
			}

			if (totalCellsWidth < maxAvailableWidthForCells && data->numColumns > 0)
			{
				int extra = maxAvailableWidthForCells - totalCellsWidth;
				int targetColumn = -1;

				// Prefer giving extra space to an explicit percentage column.
				// This matches common old HTML layouts where width=100% is the flexible middle column.
				for (int i = 0; i < data->numColumns; i++)
				{
					if (data->columns[i].explicitWidthPercentage)
					{
						targetColumn = i;
						break;
					}
				}

				// If there is no percentage column, use the last non-fixed column.
				if (targetColumn < 0)
				{
					for (int i = data->numColumns - 1; i >= 0; i--)
					{
						if (!data->columns[i].explicitWidthPixels)
						{
							targetColumn = i;
							break;
						}
					}
				}

				// Fallback to the old behaviour only if all columns are fixed.
				if (targetColumn < 0)
				{
					targetColumn = data->numColumns - 1;
				}

				if (targetColumn >= 0 && targetColumn < data->numColumns)
				{
					data->columns[targetColumn].calculatedWidth += extra;
				}
			}
		}

		layout.PushCursor();
		layout.PushLayout();

		int available = layout.AvailableWidth();
		if (data->totalWidth < available)
		{
			int alignmentPadding = 0;

			if (node->GetStyle().alignment == ElementAlignment::Center)
			{
				alignmentPadding = (available - data->totalWidth) / 2;
			}
			else if (node->GetStyle().alignment == ElementAlignment::Right)
			{
				alignmentPadding = (available - data->totalWidth);
			}
			if (alignmentPadding)
			{
				layout.PadHorizontal(alignmentPadding, 0);
				node->anchor = layout.Cursor();
			}
		}

		data->state = Data::FinalisingLayout;
		layout.RecalculateLayoutForNode(node);

		layout.PopLayout();
		layout.PopCursor();

		data->state = Data::FinishedLayout;
	}

	node->size.y = 0;

	for (TableRowNode::Data* row = data->firstRow; row; row = row->nextRow)
	{
		if (!row->nextRow)
		{
			// Use last row's dimensions to calculate how tall the table should be
			int bottom = row->anchor.y + row->size.y;
			node->size.y = bottom - node->anchor.y + data->cellSpacing;
		}
	}

	if (node->size.y < 0)
	{
		node->size.y = 0;
	}

	if (layout.tableDepth > 0)
	{
		layout.tableDepth--;
	}

	layout.PadVertical(node->size.y);
	layout.BreakNewLine();
}

// Table row node

TableRowNode::Data* TableRowNode::Construct(Allocator& allocator)
{
	return allocator.Alloc<TableRowNode::Data>();
}

void TableRowNode::BeginLayoutContext(Layout& layout, Node* node)
{
	TableRowNode::Data* data = static_cast<TableRowNode::Data*>(node);

	layout.BreakNewLine();

	TableNode::Data* tableData = node->FindParentDataOfType<TableNode::Data>(Node::Table);
	if (tableData)
	{
		if (tableData->IsGeneratingLayout())
		{
			if (!tableData->HasGeneratedCellGrid())
			{
				if (!tableData->firstRow)
				{
					tableData->firstRow = data;
					tableData->lastRow = data;
				}
				else
				{
					if (!tableData->lastRow)
					{
						for (TableRowNode::Data* row = tableData->firstRow; row; row = row->nextRow)
						{
							tableData->lastRow = row;
						}
					}

					tableData->lastRow->nextRow = data;
					tableData->lastRow = data;
				}

				data->rowIndex = tableData->numRows;
				tableData->numRows++;
			}
		}
		else
		{
			node->anchor = layout.Cursor();
			node->size.x = tableData->totalWidth;
		}
	}

	layout.PushCursor();
	layout.PushLayout();
}

void TableRowNode::EndLayoutContext(Layout& layout, Node* node)
{
	TableRowNode::Data* data = static_cast<TableRowNode::Data*>(node);
	TableNode::Data* tableData = node->FindParentDataOfType<TableNode::Data>(Node::Table);

	if (tableData)
	{
		layout.BreakNewLine();
		layout.PopLayout();
		layout.PopCursor();

		if (!tableData->IsGeneratingLayout())
		{
			node->size.y = 0;

			for (TableCellNode::Data* cellData = data->firstCell; cellData; cellData = cellData->nextCell)
			{
				int cellBottom = cellData->anchor.y + cellData->size.y;
				if (cellBottom > node->anchor.y + node->size.y)
				{
					node->size.y = cellBottom - node->anchor.y;
				}
			}

			if (node->size.y < 0)
			{
				node->size.y = 0;
			}

			for (TableCellNode::Data* cellData = data->firstCell; cellData; cellData = cellData->nextCell)
			{
				cellData->size.y = node->size.y;
			}

			layout.PadVertical(node->size.y + tableData->cellSpacing);
		}
	}
}

void TableRowNode::ApplyStyle(Node* node)
{
	ElementStyle style = node->GetStyle();
	style.alignment = ElementAlignment::Left;
	node->SetStyle(style);
}

// Table cell node

TableCellNode::Data* TableCellNode::Construct(Allocator& allocator, bool isHeader)
{
	return allocator.Alloc<TableCellNode::Data>(isHeader);
}

void TableCellNode::ApplyStyle(Node* node)
{
	TableCellNode::Data* data = static_cast<TableCellNode::Data*>(node);
	ElementStyle style = node->GetStyle();

	if (data->isHeader)
	{
		style.alignment = ElementAlignment::Center;
		style.fontStyle = FontStyle::Bold;
	}
	else
	{
		style.alignment = ElementAlignment::Left;
	}
	node->SetStyle(style);
}

void TableCellNode::BeginLayoutContext(Layout& layout, Node* node)
{
	TableCellNode::Data* data = static_cast<TableCellNode::Data*>(node);

	TableNode::Data* tableData = node->FindParentDataOfType<TableNode::Data>(Node::Table);
	TableRowNode::Data* rowData = node->FindParentDataOfType<TableRowNode::Data>(Node::TableRow);

	layout.PushLayout();

	if (tableData && rowData)
	{
		if (tableData->IsGeneratingLayout())
		{
			if (!tableData->HasGeneratedCellGrid())
			{
				if (!rowData->firstCell)
				{
					rowData->firstCell = data;
					rowData->lastCell = data;
				}
				else
				{
					if (!rowData->lastCell)
					{
						for (TableCellNode::Data* cell = rowData->firstCell; cell; cell = cell->nextCell)
						{
							rowData->lastCell = cell;
						}
					}

					rowData->lastCell->nextCell = data;
					rowData->lastCell = data;
				}

				data->rowIndex = rowData->rowIndex;
				data->columnIndex = rowData->numCells;
				rowData->numCells++;
			}
		}
		else
		{
			node->anchor = layout.Cursor();

			int span = ClampCellColumnSpan(tableData, data);

			if (!span)
			{
				node->size.x = 0;
			}
			else
			{
				node->size.x = tableData->columns[data->columnIndex].calculatedWidth;

				for (int n = 1; n < span; n++)
				{
					node->size.x += tableData->columns[data->columnIndex + n].calculatedWidth + tableData->cellSpacing;
				}
			}

			if (node->size.x < 0)
			{
				node->size.x = 0;
			}

			layout.RestrictHorizontal(node->size.x);
			layout.PadHorizontal(tableData->cellPadding, tableData->cellPadding);
		}
	}

	layout.PushCursor();

	if (tableData)
	{
		layout.PadVertical(tableData->cellPadding);
	}
}

void TableCellNode::EndLayoutContext(Layout& layout, Node* node)
{
	TableCellNode::Data* data = static_cast<TableCellNode::Data*>(node);

	TableNode::Data* tableData = node->FindParentDataOfType<TableNode::Data>(Node::Table);
	TableRowNode::Data* rowData = node->FindParentDataOfType<TableRowNode::Data>(Node::TableRow);

	if (tableData)
	{
		Rect rect;
		node->CalculateEncapsulatingRect(rect);
		node->size.y = rect.y + rect.height + tableData->cellPadding - node->anchor.y;

		if (node->size.y < 0)
		{
			node->size.y = 0;
		}

		if (tableData->IsGeneratingLayout())
		{
			node->size.x = rect.width;

			if (node->size.x < 0)
			{
				node->size.x = 0;
			}
		}
	}

	layout.BreakNewLine();
	layout.PopCursor();
	layout.PopLayout();

	if (tableData && !tableData->IsGeneratingLayout())
	{
		layout.PadHorizontal(node->size.x + tableData->cellSpacing, 0);
	}
}

void TableCellNode::Draw(DrawContext& context, Node* node)
{
	uint8_t borderColour = Platform::video->colourScheme.textColour;

	TableNode::Data* tableData = node->FindParentDataOfType<TableNode::Data>(Node::Table);
	Node* rowNode = node->FindParentOfType(Node::TableRow);
	TableCellNode::Data* data = static_cast<TableCellNode::Data*>(node);

	if (tableData && !tableData->IsGeneratingLayout() && rowNode)
	{
		int x = node->anchor.x;
		int y = node->anchor.y;
		int w = node->size.x;
		int h = node->size.y;

		if (w <= 0 || h <= 0)
		{
			return;
		}

		bool needsFill = context.surface->format != DrawSurface::Format_1BPP
			&& data->bgColour != TRANSPARENT_COLOUR_VALUE
			&& data->bgColour != tableData->bgColour;

		if (tableData->border)
		{
			context.surface->HLine(context, x, y, w, borderColour);
			context.surface->HLine(context, x, y + h - 1, w, borderColour);

			if (h > 2)
			{
				context.surface->VLine(context, x, y + 1, h - 2, borderColour);
				context.surface->VLine(context, x + w - 1, y + 1, h - 2, borderColour);
			}

			if (needsFill && w > 2 && h > 2)
			{
				context.surface->FillRect(context, x + 1, y + 1, w - 2, h - 2, data->bgColour);
			}
		}
		else if (data->bgColour != TRANSPARENT_COLOUR_VALUE && context.surface->format != DrawSurface::Format_1BPP)
		{
			if (needsFill)
			{
				context.surface->FillRect(context, x, y, w, h, data->bgColour);
			}
		}
	}
}
