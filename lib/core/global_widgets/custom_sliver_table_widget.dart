import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_style.dart';

// Sliver-based data table: a header sliver + a lazily-built (virtualized)
// row list sliver. Meant to be used as one entry in a CustomScrollView's
// `slivers` list — combine with other slivers (e.g. a footer loader) the way
// PokemonListView does. Unlike CustomTableWidget, rows are only built as they
// scroll into view, which matters once a paginated list grows large.
//
// isHeaderSticky defaults to false: with pinned:true, the header's
// RenderSliverPinnedPersistentHeader can throw a "layoutExtent exceeds
// paintExtent" SliverGeometry assertion when this widget is disposed mid
// route-transition (observed navigating away from the Pokemon list to its
// detail screen) — a framework-level interaction between a pinned
// SliverPersistentHeader and SliverMainAxisGroup, not anything data-specific.
// Only opt into isHeaderSticky: true if the screen never navigates away
// while this widget is still mounted.
class CustomSliverTableWidget extends StatefulWidget {
  const CustomSliverTableWidget({
    super.key,
    required this.columns,
    required this.rowCount,
    required this.cellBuilder,
    this.columnFlex,
    this.onRowTap,
    this.isHeaderSticky = false,
    this.headerHeight = 44,
    this.rowHeight = 56,
  });

  final List<String> columns;
  final int rowCount;
  final Widget Function(int rowIndex, int columnIndex) cellBuilder;
  final List<int>? columnFlex;
  final void Function(int rowIndex)? onRowTap;
  final bool isHeaderSticky;
  final double headerHeight;
  final double rowHeight;

  @override
  State<CustomSliverTableWidget> createState() => _CustomSliverTableWidgetState();
}

class _CustomSliverTableWidgetState extends State<CustomSliverTableWidget> {
  int? _hoveredIndex;

  List<int> get _flex => widget.columnFlex ?? List.filled(widget.columns.length, 1);

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        SliverPersistentHeader(
          pinned: widget.isHeaderSticky,
          delegate: _StickyHeaderDelegate(
            height: widget.headerHeight,
            child: _buildHeaderRow(),
          ),
        ),
        SliverList.builder(
          itemCount: widget.rowCount,
          itemBuilder: (context, index) => _buildBodyRow(index),
        ),
      ],
    );
  }

  Widget _buildHeaderRow() {
    return Container(
      color: AppColors.greyColor300,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          for (int i = 0; i < widget.columns.length; i++)
            Expanded(
              flex: _flex[i],
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                child: Text(widget.columns[i], style: AppTextStyle.textStyleSmallBold),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBodyRow(int index) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hoveredIndex = index),
      onExit: (_) => setState(() => _hoveredIndex = null),
      child: InkWell(
        onTap: widget.onRowTap == null ? null : () => widget.onRowTap!(index),
        child: Container(
          height: widget.rowHeight,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: _hoveredIndex == index
                ? AppColors.greyColor300.withValues(alpha: 0.6)
                : (index.isEven ? AppColors.whiteColor : AppColors.greyColor300.withValues(alpha: 0.3)),
            border: Border(bottom: BorderSide(color: AppColors.greyColor300)),
          ),
          child: Row(
            children: [
              for (int col = 0; col < widget.columns.length; col++)
                Expanded(
                  flex: _flex[col],
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    child: widget.cellBuilder(index, col),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  _StickyHeaderDelegate({required this.child, this.height = 44});

  final Widget child;
  final double height;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => child;

  @override
  bool shouldRebuild(covariant _StickyHeaderDelegate oldDelegate) =>
      oldDelegate.child != child || oldDelegate.height != height;
}
