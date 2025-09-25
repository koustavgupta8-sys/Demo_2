import 'package:flutter/material.dart';

import '../presentation/home_dashboard/home_dashboard.dart';
import '../presentation/login_screen/login_screen.dart';
import '../presentation/my_bookings/my_bookings.dart';
import '../presentation/service_category_listing/service_category_listing.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/user_profile/user_profile.dart';

class AppRoutes {
  static const String initial = splashScreen;

  static const String splashScreen = '/splash_screen';
  static const String homeDashboard = '/home_dashboard';
  static const String loginScreen = '/login_screen';
  static const String myBookings = '/my_bookings';
  static const String serviceCategoryListing = '/service_category_listing';
  static const String userProfile = '/user_profile';
  static const String bookingConfirmation = '/booking_confirmation';

  static Map<String, WidgetBuilder> get routes => {
        splashScreen: (context) => const SplashScreen(),
        homeDashboard: (context) => const HomeDashboard(),
        loginScreen: (context) => const LoginScreen(),
        myBookings: (context) => const MyBookings(),
        serviceCategoryListing: (context) => const ServiceCategoryListing(),
        userProfile: (context) => const UserProfile(),
      };
}
