import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class LogoHeaderWidget extends StatelessWidget {
  const LogoHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Servanza Logo
        Container(
          width: 20.w,
          height: 20.w,
          decoration: BoxDecoration(
            color: AppTheme.accentGreen,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppTheme.accentGreen.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Center(
            child: Text(
              'S',
              style: GoogleFonts.poppins(
                fontSize: 32.sp,
                fontWeight: FontWeight.w700,
                color: AppTheme.primaryBlack,
                letterSpacing: -0.5,
              ),
            ),
          ),
        ),

        SizedBox(height: 2.h),

        // App Name
        Text(
          'SERVANZA',
          style: GoogleFonts.poppins(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            color: AppTheme.pureWhite,
            letterSpacing: 2,
          ),
        ),

        SizedBox(height: 0.5.h),

        // Tagline
        Text(
          'DONE FOR YOU',
          style: GoogleFonts.poppins(
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            color: AppTheme.accentGreen,
            letterSpacing: 1,
          ),
        ),

        SizedBox(height: 4.h),

        // Welcome Text
        Text(
          'Welcome Back',
          style: GoogleFonts.poppins(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: AppTheme.pureWhite,
          ),
        ),

        SizedBox(height: 1.h),

        Text(
          'Sign in to continue to your account',
          style: GoogleFonts.poppins(
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            color: AppTheme.mediumGray,
          ),
        ),
      ],
    );
  }
}