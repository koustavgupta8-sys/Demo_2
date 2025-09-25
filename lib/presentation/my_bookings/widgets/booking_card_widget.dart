import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class BookingCardWidget extends StatelessWidget {
  final Map<String, dynamic> booking;
  final bool isUpcoming;
  final VoidCallback? onTap;
  final VoidCallback? onReschedule;
  final VoidCallback? onCancel;
  final VoidCallback? onContact;
  final VoidCallback? onRate;
  final VoidCallback? onRebook;
  final VoidCallback? onDownload;

  const BookingCardWidget({
    super.key,
    required this.booking,
    required this.isUpcoming,
    this.onTap,
    this.onReschedule,
    this.onCancel,
    this.onContact,
    this.onRate,
    this.onRebook,
    this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkGray : AppTheme.pureWhite,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppTheme.shadowLight,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            _buildBookingHeader(context),
            _buildBookingDetails(context),
            if (isUpcoming)
              _buildUpcomingActions(context)
            else
              _buildPastActions(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingHeader(BuildContext context) {
    final theme = Theme.of(context);
    final status = booking["status"] as String;

    return Container(
      padding: EdgeInsets.all(4.w),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CustomImageWidget(
              imageUrl: booking["serviceImage"] as String,
              width: 15.w,
              height: 15.w,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking["serviceName"] as String,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 0.5.h),
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CustomImageWidget(
                        imageUrl: booking["providerImage"] as String,
                        width: 6.w,
                        height: 6.w,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Expanded(
                      child: Text(
                        booking["providerName"] as String,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.mediumGray,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          _buildStatusBadge(status),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color badgeColor;
    Color textColor;

    switch (status.toLowerCase()) {
      case 'pending':
        badgeColor = AppTheme.warningAmber;
        textColor = AppTheme.primaryBlack;
        break;
      case 'confirmed':
        badgeColor = AppTheme.successGreen;
        textColor = AppTheme.pureWhite;
        break;
      case 'completed':
        badgeColor = AppTheme.mediumGray;
        textColor = AppTheme.pureWhite;
        break;
      default:
        badgeColor = AppTheme.mediumGray;
        textColor = AppTheme.pureWhite;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: badgeColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
    );
  }

  Widget _buildBookingDetails(BuildContext context) {
    final theme = Theme.of(context);
    final bookingDate = DateTime.parse(booking["date"] as String);
    final bookingTime = booking["time"] as String;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        children: [
          Divider(color: AppTheme.mediumGray.withValues(alpha: 0.3)),
          SizedBox(height: 1.h),
          Row(
            children: [
              CustomIconWidget(
                iconName: 'calendar_today',
                color: AppTheme.accentGreen,
                size: 16,
              ),
              SizedBox(width: 2.w),
              Text(
                "${bookingDate.day}/${bookingDate.month}/${bookingDate.year}",
                style: theme.textTheme.bodyMedium,
              ),
              SizedBox(width: 4.w),
              CustomIconWidget(
                iconName: 'access_time',
                color: AppTheme.accentGreen,
                size: 16,
              ),
              SizedBox(width: 2.w),
              Text(
                bookingTime,
                style: theme.textTheme.bodyMedium,
              ),
              const Spacer(),
              Text(
                "ID: ${booking["bookingId"]}",
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.mediumGray,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          if (isUpcoming && booking["status"] == "Confirmed") ...[
            SizedBox(height: 1.h),
            _buildCountdownTimer(context),
          ],
          SizedBox(height: 2.h),
        ],
      ),
    );
  }

  Widget _buildCountdownTimer(BuildContext context) {
    final theme = Theme.of(context);
    final bookingDate = DateTime.parse(booking["date"] as String);
    final now = DateTime.now();
    final difference = bookingDate.difference(now);

    if (difference.isNegative) {
      return Container();
    }

    final days = difference.inDays;
    final hours = difference.inHours % 24;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: AppTheme.accentGreen.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIconWidget(
            iconName: 'schedule',
            color: AppTheme.accentGreen,
            size: 14,
          ),
          SizedBox(width: 2.w),
          Text(
            days > 0 ? "$days days, $hours hours left" : "$hours hours left",
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppTheme.accentGreen,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingActions(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.softGray.withValues(alpha: 0.3),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildActionButton(
              context,
              "Reschedule",
              Icons.schedule,
              AppTheme.infoBlue,
              onReschedule,
            ),
          ),
          SizedBox(width: 2.w),
          Expanded(
            child: _buildActionButton(
              context,
              "Cancel",
              Icons.cancel_outlined,
              AppTheme.errorRed,
              onCancel,
            ),
          ),
          SizedBox(width: 2.w),
          Expanded(
            child: _buildActionButton(
              context,
              "Contact",
              Icons.phone,
              AppTheme.accentGreen,
              onContact,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPastActions(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.softGray.withValues(alpha: 0.3),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildActionButton(
              context,
              "Rate",
              Icons.star_outline,
              AppTheme.warningAmber,
              onRate,
            ),
          ),
          SizedBox(width: 2.w),
          Expanded(
            child: _buildActionButton(
              context,
              "Rebook",
              Icons.refresh,
              AppTheme.accentGreen,
              onRebook,
            ),
          ),
          SizedBox(width: 2.w),
          Expanded(
            child: _buildActionButton(
              context,
              "Invoice",
              Icons.download,
              AppTheme.infoBlue,
              onDownload,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    String label,
    IconData icon,
    Color color,
    VoidCallback? onPressed,
  ) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 1.5.h),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: icon.toString().split('.').last,
              color: color,
              size: 18,
            ),
            SizedBox(height: 0.5.h),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
