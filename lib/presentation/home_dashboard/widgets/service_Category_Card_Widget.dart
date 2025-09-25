import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ServiceCategoryCardWidget extends StatelessWidget {
  final Map<String, dynamic> category;
  final VoidCallback? onTap;

  const ServiceCategoryCardWidget({
    super.key,
    required this.category,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap ??
          () => Navigator.pushNamed(context, '/service-category-listing'),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkGray : AppTheme.pureWhite,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: isDark ? AppTheme.shadowDark : AppTheme.shadowLight,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                  color: AppTheme.accentGreen.withValues(alpha: 0.1),
                ),
                child: Center(
                  child: CustomImageWidget(
                    imageUrl: category['mascot'] as String,
                    width: 15.w,
                    height: 15.w,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.all(3.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      category['name'] as String,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color:
                            isDark ? AppTheme.pureWhite : AppTheme.primaryBlack,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      category['description'] as String,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.mediumGray,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
