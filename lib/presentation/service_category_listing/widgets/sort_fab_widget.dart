import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SortFabWidget extends StatelessWidget {
  final String currentSort;
  final Function(String) onSortChanged;

  const SortFabWidget({
    super.key,
    required this.currentSort,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () => _showSortOptions(context),
      backgroundColor: AppTheme.accentGreen,
      foregroundColor: AppTheme.primaryBlack,
      child: CustomIconWidget(
        iconName: 'sort',
        color: AppTheme.primaryBlack,
        size: 24,
      ),
    );
  }

  void _showSortOptions(BuildContext context) {
    final sortOptions = [
      {'value': 'popularity', 'label': 'Popularity', 'icon': 'trending_up'},
      {
        'value': 'price_low',
        'label': 'Price: Low to High',
        'icon': 'arrow_upward'
      },
      {
        'value': 'price_high',
        'label': 'Price: High to Low',
        'icon': 'arrow_downward'
      },
      {'value': 'rating', 'label': 'Highest Rated', 'icon': 'star'},
      {'value': 'availability', 'label': 'Availability', 'icon': 'schedule'},
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHandle(),
            _buildHeader(context),
            ...sortOptions.map((option) => _buildSortOption(
                  context,
                  option['value'] as String,
                  option['label'] as String,
                  option['icon'] as String,
                )),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  Widget _buildHandle() {
    return Container(
      margin: EdgeInsets.only(top: 2.h),
      width: 12.w,
      height: 0.5.h,
      decoration: BoxDecoration(
        color: AppTheme.mediumGray,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(4.w),
      child: Text(
        'Sort Services',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }

  Widget _buildSortOption(
    BuildContext context,
    String value,
    String label,
    String iconName,
  ) {
    final isSelected = currentSort == value;
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        onSortChanged(value);
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.5.h),
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.accentGreen.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppTheme.accentGreen
                : AppTheme.mediumGray.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.accentGreen
                    : AppTheme.mediumGray.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: CustomIconWidget(
                iconName: iconName,
                color: isSelected ? AppTheme.primaryBlack : AppTheme.mediumGray,
                size: 20,
              ),
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: isSelected
                      ? AppTheme.accentGreen
                      : theme.textTheme.bodyLarge?.color,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
            if (isSelected)
              CustomIconWidget(
                iconName: 'check_circle',
                color: AppTheme.accentGreen,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
}
