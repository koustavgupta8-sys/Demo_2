import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../models/service_category.dart';
import '../../../theme/app_theme.dart';

class CategoryHeaderWidget extends StatelessWidget {
  final ServiceCategory category;

  const CategoryHeaderWidget({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.primaryBlack : AppTheme.pureWhite,
        border: Border(
          bottom: BorderSide(
            color: AppTheme.mediumGray.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Category emoji with enhanced styling
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.accentGreen.withValues(alpha: 0.2),
                  AppTheme.accentGreen.withValues(alpha: 0.1),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppTheme.accentGreen.withValues(alpha: 0.3),
                width: 1.5,
              ),
            ),
            child: Text(
              category.emoji,
              style: TextStyle(fontSize: 24),
            ),
          ),
          SizedBox(width: 4.w),

          // Category info with enhanced styling
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text(
                      category.name,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color:
                            isDark ? AppTheme.pureWhite : AppTheme.primaryBlack,
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      category.emoji,
                      style: TextStyle(fontSize: 20),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                Text(
                  category.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.mediumGray,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 1.5.h),

                // Service count with neon styling
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.accentGreen,
                        AppTheme.accentGreen.withValues(alpha: 0.8),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.accentGreen.withValues(alpha: 0.4),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    '${category.serviceCount} Services Available',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: AppTheme.primaryBlack,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
