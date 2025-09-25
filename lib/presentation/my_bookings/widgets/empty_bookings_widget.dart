import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EmptyBookingsWidget extends StatelessWidget {
  final bool isUpcoming;
  final VoidCallback? onBrowseServices;

  const EmptyBookingsWidget({
    super.key,
    required this.isUpcoming,
    this.onBrowseServices,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildIllustration(),
            SizedBox(height: 4.h),
            Text(
              isUpcoming ? "No upcoming bookings" : "No past bookings",
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 2.h),
            Text(
              isUpcoming
                  ? "You haven't booked any services yet.\nStart exploring our amazing services!"
                  : "You don't have any completed bookings.\nOnce you complete a service, it will appear here.",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.mediumGray,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4.h),
            if (isUpcoming) _buildBrowseButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildIllustration() {
    return Container(
      width: 40.w,
      height: 40.w,
      decoration: BoxDecoration(
        color: AppTheme.accentGreen.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: CustomIconWidget(
          iconName: isUpcoming ? 'event_note' : 'history',
          color: AppTheme.accentGreen,
          size: 60,
        ),
      ),
    );
  }

  Widget _buildBrowseButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onBrowseServices ??
            () => Navigator.pushNamed(context, '/service-category-listing'),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.accentGreen,
          foregroundColor: AppTheme.primaryBlack,
          padding: EdgeInsets.symmetric(vertical: 2.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: 'explore',
              color: AppTheme.primaryBlack,
              size: 20,
            ),
            SizedBox(width: 2.w),
            Text(
              "Browse Services",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
