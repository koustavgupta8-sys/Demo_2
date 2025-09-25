import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoAnimationController;
  late AnimationController _taglineAnimationController;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoFadeAnimation;
  late Animation<double> _taglineFadeAnimation;
  late Animation<Offset> _taglineSlideAnimation;

  bool _isInitialized = false;
  bool _hasError = false;
  int _retryCount = 0;
  static const int _maxRetries = 3;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeApp();
  }

  void _setupAnimations() {
    // Logo animation controller
    _logoAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Tagline animation controller
    _taglineAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Logo scale animation
    _logoScaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: Curves.elasticOut,
    ));

    // Logo fade animation
    _logoFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
    ));

    // Tagline fade animation
    _taglineFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _taglineAnimationController,
      curve: Curves.easeIn,
    ));

    // Tagline slide animation
    _taglineSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _taglineAnimationController,
      curve: Curves.easeOutCubic,
    ));

    // Start logo animation immediately
    _logoAnimationController.forward();

    // Start tagline animation after logo animation completes
    _logoAnimationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _taglineAnimationController.forward();
      }
    });
  }

  Future<void> _initializeApp() async {
    try {
      // Simulate critical background tasks
      await Future.wait([
        _checkAuthenticationStatus(),
        _loadUserPreferences(),
        _fetchServiceCategories(),
        _prepareCachedData(),
      ]).timeout(
        const Duration(seconds: 5),
        onTimeout: () {
          throw Exception('Initialization timeout');
        },
      );

      setState(() {
        _isInitialized = true;
        _hasError = false;
      });

      // Wait for animations to complete before navigation
      await Future.delayed(const Duration(milliseconds: 2500));

      if (mounted) {
        _navigateToNextScreen();
      }
    } catch (e) {
      setState(() {
        _hasError = true;
      });

      if (_retryCount < _maxRetries) {
        _retryCount++;
        await Future.delayed(const Duration(seconds: 2));
        if (mounted) {
          _initializeApp();
        }
      } else {
        // Show retry option after max retries
        await Future.delayed(const Duration(seconds: 3));
        if (mounted) {
          _showRetryDialog();
        }
      }
    }
  }

  Future<void> _checkAuthenticationStatus() async {
    // Simulate authentication check
    await Future.delayed(const Duration(milliseconds: 800));
  }

  Future<void> _loadUserPreferences() async {
    // Simulate loading user preferences
    await Future.delayed(const Duration(milliseconds: 600));
  }

  Future<void> _fetchServiceCategories() async {
    // Simulate fetching service categories
    await Future.delayed(const Duration(milliseconds: 1000));
  }

  Future<void> _prepareCachedData() async {
    // Simulate preparing cached data
    await Future.delayed(const Duration(milliseconds: 700));
  }

  void _navigateToNextScreen() {
    // Navigation logic based on user state
    // For demo purposes, navigate to home dashboard
    // In real implementation, check authentication status
    Navigator.pushReplacementNamed(context, '/home-dashboard');
  }

  void _showRetryDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppTheme.darkTheme.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            'Connection Error',
            style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.pureWhite,
            ),
          ),
          content: Text(
            'Unable to connect to our services. Please check your internet connection and try again.',
            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.mediumGray,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _retryCount = 0;
                setState(() {
                  _hasError = false;
                });
                _initializeApp();
              },
              child: Text(
                'Retry',
                style: TextStyle(
                  color: AppTheme.accentGreen,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                SystemNavigator.pop();
              },
              child: Text(
                'Exit',
                style: TextStyle(
                  color: AppTheme.mediumGray,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _logoAnimationController.dispose();
    _taglineAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBlack,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light.copyWith(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: AppTheme.primaryBlack,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Spacer to push content to center
                const Spacer(flex: 2),

                // Logo Section
                _buildLogoSection(),

                SizedBox(height: 3.h),

                // Tagline Section
                _buildTaglineSection(),

                // Spacer to maintain center alignment
                const Spacer(flex: 2),

                // Loading Indicator Section
                _buildLoadingSection(),

                SizedBox(height: 8.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogoSection() {
    return AnimatedBuilder(
      animation: _logoAnimationController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _logoFadeAnimation,
          child: ScaleTransition(
            scale: _logoScaleAnimation,
            child: Container(
              width: 25.w,
              height: 25.w,
              decoration: BoxDecoration(
                color: AppTheme.accentGreen,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.accentGreen.withValues(alpha: 0.3),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  'S',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.primaryBlack,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTaglineSection() {
    return AnimatedBuilder(
      animation: _taglineAnimationController,
      builder: (context, child) {
        return SlideTransition(
          position: _taglineSlideAnimation,
          child: FadeTransition(
            opacity: _taglineFadeAnimation,
            child: Text(
              'DONE FOR YOU',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: AppTheme.accentGreen,
                letterSpacing: 2.0,
                shadows: [
                  Shadow(
                    color: AppTheme.accentGreen.withValues(alpha: 0.5),
                    blurRadius: 8,
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoadingSection() {
    if (_hasError && _retryCount >= _maxRetries) {
      return Column(
        children: [
          CustomIconWidget(
            iconName: 'error_outline',
            color: AppTheme.errorRed,
            size: 6.w,
          ),
          SizedBox(height: 1.h),
          Text(
            'Connection failed',
            style: TextStyle(
              fontSize: 12.sp,
              color: AppTheme.errorRed,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      );
    }

    if (_hasError) {
      return Column(
        children: [
          SizedBox(
            width: 5.w,
            height: 5.w,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(AppTheme.accentGreen),
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Retrying... (${_retryCount}/$_maxRetries)',
            style: TextStyle(
              fontSize: 11.sp,
              color: AppTheme.mediumGray,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      );
    }

    return Column(
      children: [
        SizedBox(
          width: 5.w,
          height: 5.w,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.accentGreen),
          ),
        ),
        SizedBox(height: 1.h),
        Text(
          _isInitialized ? 'Ready!' : 'Loading services...',
          style: TextStyle(
            fontSize: 11.sp,
            color: AppTheme.mediumGray,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
