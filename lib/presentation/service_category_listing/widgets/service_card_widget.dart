import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../models/service.dart';

class ServiceCardWidget extends StatelessWidget {
  final Service service;
  final VoidCallback onTap;
  final VoidCallback onBookNow;
  final VoidCallback onFavorite;
  final VoidCallback onShare;
  final VoidCallback onViewReviews;

  const ServiceCardWidget({
    super.key,
    required this.service,
    required this.onTap,
    required this.onBookNow,
    required this.onFavorite,
    required this.onShare,
    required this.onViewReviews,
  });

  String _getAvailabilityText(String availability) {
    switch (availability) {
      case 'today':
        return 'Available Today';
      case 'tomorrow':
        return 'Available Tomorrow';
      case 'week':
        return 'This Week';
      default:
        return 'Available';
    }
  }

  Color _getAvailabilityColor(String availability) {
    switch (availability) {
      case 'today':
        return AppTheme.accentGreen;
      case 'tomorrow':
        return Colors.orange;
      case 'week':
        return Colors.blue;
      default:
        return AppTheme.mediumGray;
    }
  }

  Color _getServiceTypeColor(String serviceType) {
    switch (serviceType) {
      case 'premium':
        return Colors.purple;
      case 'standard':
        return AppTheme.accentGreen;
      case 'basic':
        return Colors.blue;
      default:
        return AppTheme.mediumGray;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
        margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        decoration: BoxDecoration(
            color: isDark ? AppTheme.primaryBlack : AppTheme.pureWhite,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
                color: AppTheme.accentGreen.withValues(alpha: 0.2), width: 1.5),
            boxShadow: [
              BoxShadow(
                  color: AppTheme.accentGreen.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4)),
            ]),
        child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Service image with overlay
              _buildImageSection(context),

              // Service details
              Padding(
                  padding: EdgeInsets.all(4.w),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Service name and subtitle
                        _buildServiceTitle(theme, isDark),
                        SizedBox(height: 1.h),

                        // Rating and reviews
                        _buildRatingSection(theme),
                        SizedBox(height: 1.5.h),

                        // Tags (availability, service type)
                        _buildTagsSection(theme),
                        SizedBox(height: 2.h),

                        // Price and action buttons
                        _buildActionSection(theme, isDark),
                      ])),
            ])));
  }

  Widget _buildImageSection(BuildContext context) {
    return Stack(children: [
      ClipRRect(
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16), topRight: Radius.circular(16)),
          child: CustomImageWidget(
              imageUrl: service.imageUrl,
              height: 25.h, width: double.infinity, fit: BoxFit.cover)),

      // Gradient overlay
      Container(
          height: 25.h,
          decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16), topRight: Radius.circular(16)),
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AppTheme.primaryBlack.withValues(alpha: 0.7),
                  ]))),

      // Featured badge
      if (service.isFeatured)
        Positioned(
            top: 2.h,
            left: 3.w,
            child: Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [
                      AppTheme.accentGreen,
                      AppTheme.accentGreen.withValues(alpha: 0.8)
                    ]),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                          color: AppTheme.accentGreen.withValues(alpha: 0.4),
                          blurRadius: 6,
                          offset: const Offset(0, 2)),
                    ]),
                child: Text('✨ FEATURED',
                    style: TextStyle(
                        color: AppTheme.primaryBlack,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8)))),

      // Favorite button
      Positioned(
          top: 2.h,
          right: 3.w,
          child: InkWell(
              onTap: onFavorite,
              child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      color: AppTheme.pureWhite.withValues(alpha: 0.9),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                            color: AppTheme.primaryBlack.withValues(alpha: 0.2),
                            blurRadius: 4,
                            offset: const Offset(0, 2)),
                      ]),
                  child: CustomIconWidget(
                      iconName: 'favorite_border',
                      color: AppTheme.primaryBlack,
                      size: 18)))),
    ]);
  }

  Widget _buildServiceTitle(ThemeData theme, bool isDark) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(service.name,
          style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700, color: AppTheme.accentGreen)),
      SizedBox(height: 0.5.h),
      Text(service.subtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
              color: isDark
                  ? AppTheme.mediumGray
                  : AppTheme.primaryBlack.withValues(alpha: 0.7),
              fontWeight: FontWeight.w500)),
    ]);
  }

  Widget _buildRatingSection(ThemeData theme) {
    return Row(children: [
      Container(
          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
          decoration: BoxDecoration(
              color: AppTheme.accentGreen,
              borderRadius: BorderRadius.circular(8)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            CustomIconWidget(
                iconName: 'star', color: AppTheme.primaryBlack, size: 14),
            SizedBox(width: 1.w),
            Text(service.rating.toStringAsFixed(1),
                style: theme.textTheme.labelMedium?.copyWith(
                    color: AppTheme.primaryBlack, fontWeight: FontWeight.w700)),
          ])),
      SizedBox(width: 2.w),
      InkWell(
          onTap: onViewReviews,
          child: Text('${service.reviewCount} reviews',
              style: theme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.mediumGray,
                  decoration: TextDecoration.underline))),
      const Spacer(),
      InkWell(
          onTap: onShare,
          child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                  color: AppTheme.mediumGray.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8)),
              child: CustomIconWidget(
                  iconName: 'share', color: AppTheme.mediumGray, size: 16))),
    ]);
  }

  Widget _buildTagsSection(ThemeData theme) {
    return Wrap(spacing: 2.w, runSpacing: 1.h, children: [
      // Availability tag
      Container(
          padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
          decoration: BoxDecoration(
              color: _getAvailabilityColor(service.availability)
                  .withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: _getAvailabilityColor(service.availability),
                  width: 1)),
          child: Text(_getAvailabilityText(service.availability),
              style: theme.textTheme.labelSmall?.copyWith(
                  color: _getAvailabilityColor(service.availability),
                  fontWeight: FontWeight.w600))),

      // Service type tag
      Container(
          padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
          decoration: BoxDecoration(
              color: _getServiceTypeColor(service.serviceType)
                  .withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: _getServiceTypeColor(service.serviceType), width: 1)),
          child: Text(service.serviceType.toUpperCase(),
              style: theme.textTheme.labelSmall?.copyWith(
                  color: _getServiceTypeColor(service.serviceType),
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5))),
    ]);
  }

  Widget _buildActionSection(ThemeData theme, bool isDark) {
    return Row(children: [
      Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Starting from',
            style: theme.textTheme.bodySmall
                ?.copyWith(color: AppTheme.mediumGray)),
        SizedBox(height: 0.5.h),
        Text('₹${service.startingPrice.toStringAsFixed(0)}',
            style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800, color: AppTheme.accentGreen)),
      ])),

      // Book Now button with neon effect
      Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
                AppTheme.accentGreen,
                AppTheme.accentGreen.withValues(alpha: 0.8)
              ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                    color: AppTheme.accentGreen.withValues(alpha: 0.4),
                    blurRadius: 8,
                    offset: const Offset(0, 4)),
              ]),
          child: ElevatedButton(
              onPressed: onBookNow,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)),
                  padding:
                      EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                CustomIconWidget(
                    iconName: 'bolt', color: AppTheme.primaryBlack, size: 16),
                SizedBox(width: 2.w),
                Text('Book Now',
                    style: theme.textTheme.labelLarge?.copyWith(
                        color: AppTheme.primaryBlack,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5)),
              ]))),
    ]);
  }
}