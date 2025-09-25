import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SearchBarWidget extends StatelessWidget {
  final VoidCallback? onTap;
  final VoidCallback? onVoiceSearch;

  const SearchBarWidget({
    super.key,
    this.onTap,
    this.onVoiceSearch,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: GestureDetector(
        onTap: onTap ??
            () => Navigator.pushNamed(context, '/service-category-listing'),
        child: Container(
          height: 6.h,
          decoration: BoxDecoration(
            color: isDark ? AppTheme.darkGray : AppTheme.softGray,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark
                  ? AppTheme.darkGray
                  : AppTheme.mediumGray.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              SizedBox(width: 4.w),
              CustomIconWidget(
                iconName: 'search',
                color: AppTheme.mediumGray,
                size: 20,
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Text(
                  'Search for services...',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.mediumGray,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onVoiceSearch,
                child: Container(
                  padding: EdgeInsets.all(2.w),
                  child: CustomIconWidget(
                    iconName: 'mic',
                    color: AppTheme.accentGreen,
                    size: 20,
                  ),
                ),
              ),
              SizedBox(width: 2.w),
            ],
          ),
        ),
      ),
    );
  }
}
