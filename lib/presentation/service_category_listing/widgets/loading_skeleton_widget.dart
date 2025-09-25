import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class LoadingSkeletonWidget extends StatefulWidget {
  const LoadingSkeletonWidget({super.key});

  @override
  State<LoadingSkeletonWidget> createState() => _LoadingSkeletonWidgetState();
}

class _LoadingSkeletonWidgetState extends State<LoadingSkeletonWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 2.h),
          itemCount: 6,
          itemBuilder: (context, index) => _buildSkeletonCard(),
        );
      },
    );
  }

  Widget _buildSkeletonCard() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSkeletonImage(),
          _buildSkeletonContent(),
        ],
      ),
    );
  }

  Widget _buildSkeletonImage() {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
      child: Container(
        width: double.infinity,
        height: 20.h,
        color: AppTheme.softGray.withValues(alpha: _animation.value),
      ),
    );
  }

  Widget _buildSkeletonContent() {
    return Padding(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSkeletonLine(width: 70.w),
                    SizedBox(height: 1.h),
                    _buildSkeletonLine(width: 50.w),
                  ],
                ),
              ),
              _buildSkeletonBox(width: 8.w, height: 8.w),
            ],
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              _buildSkeletonBox(width: 4.w, height: 4.w),
              SizedBox(width: 2.w),
              _buildSkeletonLine(width: 15.w),
              SizedBox(width: 4.w),
              _buildSkeletonLine(width: 25.w),
            ],
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              _buildSkeletonLine(width: 20.w),
              SizedBox(width: 2.w),
              _buildSkeletonLine(width: 15.w),
            ],
          ),
          SizedBox(height: 1.h),
          Row(
            children: [
              _buildSkeletonBox(width: 15.w, height: 3.h),
              SizedBox(width: 2.w),
              _buildSkeletonBox(width: 15.w, height: 3.h),
              SizedBox(width: 2.w),
              _buildSkeletonBox(width: 15.w, height: 3.h),
            ],
          ),
          SizedBox(height: 2.h),
          _buildSkeletonLine(width: double.infinity, height: 6.h),
        ],
      ),
    );
  }

  Widget _buildSkeletonLine({required double width, double? height}) {
    return Container(
      width: width,
      height: height ?? 2.h,
      decoration: BoxDecoration(
        color: AppTheme.softGray.withValues(alpha: _animation.value),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildSkeletonBox({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppTheme.softGray.withValues(alpha: _animation.value),
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}
