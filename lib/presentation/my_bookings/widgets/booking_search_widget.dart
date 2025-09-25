import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class BookingSearchWidget extends StatefulWidget {
  final Function(String) onSearchChanged;
  final VoidCallback? onFilterPressed;

  const BookingSearchWidget({
    super.key,
    required this.onSearchChanged,
    this.onFilterPressed,
  });

  @override
  State<BookingSearchWidget> createState() => _BookingSearchWidgetState();
}

class _BookingSearchWidgetState extends State<BookingSearchWidget> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearchActive = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 6.h,
              decoration: BoxDecoration(
                color: isDark ? AppTheme.darkGray : AppTheme.softGray,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isSearchActive
                      ? AppTheme.accentGreen
                      : AppTheme.mediumGray.withValues(alpha: 0.3),
                  width: _isSearchActive ? 2 : 1,
                ),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  widget.onSearchChanged(value);
                  setState(() {
                    _isSearchActive = value.isNotEmpty;
                  });
                },
                decoration: InputDecoration(
                  hintText: "Search bookings...",
                  hintStyle: theme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.mediumGray,
                  ),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(3.w),
                    child: CustomIconWidget(
                      iconName: 'search',
                      color: _isSearchActive
                          ? AppTheme.accentGreen
                          : AppTheme.mediumGray,
                      size: 20,
                    ),
                  ),
                  suffixIcon: _isSearchActive
                      ? GestureDetector(
                          onTap: () {
                            _searchController.clear();
                            widget.onSearchChanged('');
                            setState(() {
                              _isSearchActive = false;
                            });
                          },
                          child: Padding(
                            padding: EdgeInsets.all(3.w),
                            child: CustomIconWidget(
                              iconName: 'clear',
                              color: AppTheme.mediumGray,
                              size: 20,
                            ),
                          ),
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 4.w,
                    vertical: 1.5.h,
                  ),
                ),
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ),
          SizedBox(width: 3.w),
          GestureDetector(
            onTap:
                widget.onFilterPressed ?? () => _showFilterBottomSheet(context),
            child: Container(
              width: 6.h,
              height: 6.h,
              decoration: BoxDecoration(
                color: AppTheme.accentGreen,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: CustomIconWidget(
                  iconName: 'filter_list',
                  color: AppTheme.primaryBlack,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: theme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(6.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Filter Bookings",
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: CustomIconWidget(
                    iconName: 'close',
                    color: AppTheme.mediumGray,
                    size: 24,
                  ),
                ),
              ],
            ),
            SizedBox(height: 3.h),
            _buildFilterSection(context, "Service Type",
                ["Cleaning", "Repairs", "Pet Care", "Cooking", "Fitness"]),
            SizedBox(height: 2.h),
            _buildFilterSection(context, "Status",
                ["Pending", "Confirmed", "Completed", "Cancelled"]),
            SizedBox(height: 2.h),
            _buildFilterSection(context, "Date Range",
                ["Last 7 days", "Last 30 days", "Last 3 months", "All time"]),
            SizedBox(height: 4.h),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Clear All"),
                  ),
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Apply Filters"),
                  ),
                ),
              ],
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterSection(
      BuildContext context, String title, List<String> options) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 1.h),
        Wrap(
          spacing: 2.w,
          runSpacing: 1.h,
          children: options
              .map((option) => _buildFilterChip(context, option))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildFilterChip(BuildContext context, String label) {
    final theme = Theme.of(context);

    return FilterChip(
      label: Text(label),
      selected: false,
      onSelected: (selected) {
        // Handle filter selection
      },
      backgroundColor: theme.colorScheme.surface,
      selectedColor: AppTheme.accentGreen.withValues(alpha: 0.2),
      checkmarkColor: AppTheme.accentGreen,
      labelStyle: theme.textTheme.bodySmall,
      side: BorderSide(
        color: AppTheme.mediumGray.withValues(alpha: 0.3),
      ),
    );
  }
}
