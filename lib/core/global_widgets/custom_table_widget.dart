import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_style.dart';
import 'loading_widget.dart';
import 'no_record_widget.dart';

// Generic data table: fixed header row + a scrollable, striped body built
// from cellBuilder. Column layout is controlled via columnFlex (defaults to
// equal-width columns). Caller owns pagination — wrap this widget in a
// NotificationListener<ScrollNotification> to trigger "load more".
class CustomTableWidget extends StatelessWidget {
  const CustomTableWidget({
    super.key,
    required this.columns,
    required this.rowCount,
    required this.cellBuilder,
    this.columnFlex,
    this.onRowTap,
    this.isLoading = false,
    this.noRecordText = 'No records found',
    this.footer,
  });

  final List<String> columns;
  final int rowCount;
  final Widget Function(int rowIndex, int columnIndex) cellBuilder;
  final List<int>? columnFlex;
  final void Function(int rowIndex)? onRowTap;
  final bool isLoading;
  final String noRecordText;
  final Widget? footer;

  Map<int, TableColumnWidth> _columnWidths() {
    return {
      for (int i = 0; i < columns.length; i++)
        i: FlexColumnWidth((columnFlex != null ? columnFlex![i] : 1).toDouble()),
    };
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) return const LoadingWidget();
    if (rowCount == 0) return NoRecordWidget(message: noRecordText);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          color: AppColors.greyColor300,
          child: Table(
            columnWidths: _columnWidths(),
            children: [
              TableRow(
                children: [
                  for (final title in columns)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                      child: Text(title, style: AppTextStyle.textStyleSmallBold),
                    ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Table(
                  columnWidths: _columnWidths(),
                  defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                  border: TableBorder(
                    horizontalInside: BorderSide(color: AppColors.greyColor300),
                    verticalInside: BorderSide(color: AppColors.greyColor300),
                  ),
                  children: [
                    for (int row = 0; row < rowCount; row++)
                      TableRow(
                        decoration: BoxDecoration(
                          color: row.isEven ? AppColors.whiteColor : AppColors.greyColor300.withValues(alpha: 0.3),
                        ),
                        children: [
                          for (int col = 0; col < columns.length; col++)
                            TableRowInkWell(
                              onTap: onRowTap == null ? null : () => onRowTap!(row),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                                child: cellBuilder(row, col),
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
                if (footer != null) footer!,
              ],
            ),
          ),
        ),
      ],
    );
  }
}
