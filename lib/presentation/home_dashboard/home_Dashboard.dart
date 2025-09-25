import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/greeting_header_widget.dart';
import './widgets/promotional_banner_widget.dart';
import './widgets/recent_bookings_widget.dart';
import './widgets/search_bar_widget.dart';
import './widgets/service_categories_grid_widget.dart';

class HomeDashboard extends StatefulWidget {
  const HomeDashboard({super.key});

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard> {
  int _currentBottomIndex = 0;
  bool _isRefreshing = false;

  // Mock data for promotional banners
  final List<Map<String, dynamic>> _promotionalBanners = [
    {
      "id": 1,
      "title": "50% OFF on First Cleaning",
      "subtitle": "Professional home cleaning services",
      "image":
          "https://images.unsplash.com/photo-1581578731548-c64695cc6952?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
    },
    {
      "id": 2,
      "title": "Expert Home Repairs",
      "subtitle": "Fix everything in your home",
      "image":
          "https://images.unsplash.com/photo-1504148455328-c376907d081c?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
    },
    {
      "id": 3,
      "title": "Premium Pet Care",
      "subtitle": "Your pets deserve the best",
      "image":
          "https://images.unsplash.com/photo-1601758228041-f3b2795255f1?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
    },
  ];

  // Mock data for service categories
  final List<Map<String, dynamic>> _serviceCategories = [
    {
      "id": 1,
      "name": "Cleaniverse",
      "description": "Professional cleaning services",
      "mascot":
          "https://images.unsplash.com/photo-1527515637462-cff94eecc1ac?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "category": "cleaning",
    },
    {
      "id": 2,
      "name": "FixIt Force",
      "description": "Home repairs & maintenance",
      "mascot":
          "https://images.unsplash.com/photo-1504148455328-c376907d081c?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "category": "repairs",
    },
    {
      "id": 3,
      "name": "PawCare",
      "description": "Pet grooming & care",
      "mascot":
          "https://images.unsplash.com/photo-1601758228041-f3b2795255f1?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "category": "pets",
    },
    {
      "id": 4,
      "name": "HomeDelights",
      "description": "Cooking & meal services",
      "mascot":
          "https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "category": "cooking",
    },
    {
      "id": 5,
      "name": "ZenMode",
      "description": "Fitness & wellness",
      "mascot":
          "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "category": "fitness",
    },
    {
      "id": 6,
      "name": "DecoPro",
      "description": "Interior design services",
      "mascot":
          "https://images.unsplash.com/photo-1586023492125-27b2c045efd7?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "category": "interior",
    },
    {
      "id": 7,
      "name": "Corporaid",
      "description": "Corporate services",
      "mascot":
          "https://images.unsplash.com/photo-1497366216548-37526070297c?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "category": "corporate",
    },
  ];

  // Mock data for recent bookings
  final List<Map<String, dynamic>> _recentBookings = [
    {
      "id": 1,
      "serviceName": "Deep House Cleaning",
      "date": "Aug 15, 2025",
      "status": "Completed",
      "icon": "cleaning_services",
    },
    {
      "id": 2,
      "serviceName": "AC Repair Service",
      "date": "Aug 12, 2025",
      "status": "Completed",
      "icon": "build",
    },
    {
      "id": 3,
      "serviceName": "Pet Grooming",
      "date": "Aug 10, 2025",
      "status": "Pending",
      "icon": "pets",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppTheme.primaryBlack : AppTheme.pureWhite,
      appBar: CustomAppBar(
        title: 'Servanza',
        variant: CustomAppBarVariant.standard,
        showNotificationBadge: true,
        onSearchPressed: () =>
            Navigator.pushNamed(context, '/service-category-listing'),
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        color: AppTheme.accentGreen,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GreetingHeaderWidget(
                userName: 'Sarah',
                location: '123 Main Street, New York, NY',
                onLocationTap: _handleLocationTap,
              ),
              SearchBarWidget(
                onTap: () =>
                    Navigator.pushNamed(context, '/service-category-listing'),
                onVoiceSearch: _handleVoiceSearch,
              ),
              PromotionalBannerWidget(
                banners: _promotionalBanners,
              ),
              SizedBox(height: 3.h),
              ServiceCategoriesGridWidget(
                categories: _serviceCategories,
              ),
              RecentBookingsWidget(
                recentBookings: _recentBookings,
              ),
              SizedBox(height: 10.h), // Bottom padding for FAB
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        currentIndex: _currentBottomIndex,
        onTap: _handleBottomNavTap,
        variant: CustomBottomBarVariant.standard,
        showBadge: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () =>
            Navigator.pushNamed(context, '/service-category-listing'),
        backgroundColor: AppTheme.accentGreen,
        foregroundColor: AppTheme.primaryBlack,
        elevation: 6,
        child: CustomIconWidget(
          iconName: 'emergency',
          color: AppTheme.primaryBlack,
          size: 28,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate refresh delay
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isRefreshing = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Services updated successfully',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.pureWhite,
                ),
          ),
          backgroundColor: AppTheme.successGreen,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: EdgeInsets.all(4.w),
        ),
      );
    }
  }

  void _handleBottomNavTap(int index) {
    setState(() {
      _currentBottomIndex = index;
    });

    switch (index) {
      case 0:
        // Already on home
        break;
      case 1:
        Navigator.pushNamed(context, '/service-category-listing');
        break;
      case 2:
        Navigator.pushNamed(context, '/my-bookings');
        break;
      case 3:
        Navigator.pushNamed(context, '/user-profile');
        break;
    }
  }

  void _handleLocationTap() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(5.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Select Location',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 3.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'my_location',
                color: AppTheme.accentGreen,
                size: 24,
              ),
              title: const Text('Use Current Location'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Location updated successfully'),
                    backgroundColor: AppTheme.accentGreen,
                  ),
                );
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'edit_location',
                color: AppTheme.mediumGray,
                size: 24,
              ),
              title: const Text('Enter Address Manually'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  void _handleVoiceSearch() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Voice search feature coming soon!',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.pureWhite,
              ),
        ),
        backgroundColor: AppTheme.infoBlue,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: EdgeInsets.all(4.w),
      ),
    );
  }
}
