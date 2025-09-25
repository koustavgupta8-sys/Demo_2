import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/booking_card_widget.dart';
import './widgets/booking_search_widget.dart';
import './widgets/booking_tabs_widget.dart';
import './widgets/empty_bookings_widget.dart';

class MyBookings extends StatefulWidget {
  const MyBookings({super.key});

  @override
  State<MyBookings> createState() => _MyBookingsState();
}

class _MyBookingsState extends State<MyBookings> with TickerProviderStateMixin {
  int _selectedTabIndex = 0;
  int _bottomNavIndex = 2; // Bookings tab active
  String _searchQuery = '';
  bool _isLoading = false;
  bool _isRefreshing = false;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  // Mock data for bookings
  final List<Map<String, dynamic>> _allBookings = [
    {
      "bookingId": "SRV001",
      "serviceName": "Deep House Cleaning",
      "serviceImage":
          "https://images.unsplash.com/photo-1581578731548-c64695cc6952?fm=jpg&q=60&w=3000",
      "providerName": "Sarah Johnson",
      "providerImage":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "date": "2025-08-20T10:00:00.000Z",
      "time": "10:00 AM - 2:00 PM",
      "status": "Confirmed",
      "price": "\$120.00",
      "isUpcoming": true,
    },
    {
      "bookingId": "SRV002",
      "serviceName": "AC Repair Service",
      "serviceImage":
          "https://images.unsplash.com/photo-1621905251189-08b45d6a269e?fm=jpg&q=60&w=3000",
      "providerName": "Mike Rodriguez",
      "providerImage":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "date": "2025-08-22T14:00:00.000Z",
      "time": "2:00 PM - 4:00 PM",
      "status": "Pending",
      "price": "\$85.00",
      "isUpcoming": true,
    },
    {
      "bookingId": "SRV003",
      "serviceName": "Dog Walking Service",
      "serviceImage":
          "https://images.unsplash.com/photo-1601758228041-f3b2795255f1?fm=jpg&q=60&w=3000",
      "providerName": "Emma Wilson",
      "providerImage":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "date": "2025-08-25T08:00:00.000Z",
      "time": "8:00 AM - 9:00 AM",
      "status": "Confirmed",
      "price": "\$25.00",
      "isUpcoming": true,
    },
    {
      "bookingId": "SRV004",
      "serviceName": "Home Cooking Service",
      "serviceImage":
          "https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?fm=jpg&q=60&w=3000",
      "providerName": "Chef David Kim",
      "providerImage":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "date": "2025-08-10T18:00:00.000Z",
      "time": "6:00 PM - 8:00 PM",
      "status": "Completed",
      "price": "\$95.00",
      "isUpcoming": false,
    },
    {
      "bookingId": "SRV005",
      "serviceName": "Plumbing Repair",
      "serviceImage":
          "https://images.unsplash.com/photo-1607472586893-edb57bdc0e39?fm=jpg&q=60&w=3000",
      "providerName": "John Martinez",
      "providerImage":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "date": "2025-08-05T11:00:00.000Z",
      "time": "11:00 AM - 1:00 PM",
      "status": "Completed",
      "price": "\$150.00",
      "isUpcoming": false,
    },
    {
      "bookingId": "SRV006",
      "serviceName": "Personal Fitness Training",
      "serviceImage":
          "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?fm=jpg&q=60&w=3000",
      "providerName": "Lisa Thompson",
      "providerImage":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "date": "2025-07-28T07:00:00.000Z",
      "time": "7:00 AM - 8:00 AM",
      "status": "Completed",
      "price": "\$60.00",
      "isUpcoming": false,
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredBookings {
    List<Map<String, dynamic>> filtered = _allBookings.where((booking) {
      final isUpcoming = booking["isUpcoming"] as bool;
      final matchesTab = _selectedTabIndex == 0 ? isUpcoming : !isUpcoming;

      if (!matchesTab) return false;

      if (_searchQuery.isEmpty) return true;

      final serviceName = (booking["serviceName"] as String).toLowerCase();
      final providerName = (booking["providerName"] as String).toLowerCase();
      final bookingId = (booking["bookingId"] as String).toLowerCase();
      final query = _searchQuery.toLowerCase();

      return serviceName.contains(query) ||
          providerName.contains(query) ||
          bookingId.contains(query);
    }).toList();

    // Sort by date
    filtered.sort((a, b) {
      final dateA = DateTime.parse(a["date"] as String);
      final dateB = DateTime.parse(b["date"] as String);
      return _selectedTabIndex == 0
          ? dateA.compareTo(dateB)
          : dateB.compareTo(dateA);
    });

    return filtered;
  }

  int get _upcomingCount =>
      _allBookings.where((b) => b["isUpcoming"] as bool).length;
  int get _pastCount =>
      _allBookings.where((b) => !(b["isUpcoming"] as bool)).length;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: const CustomAppBar(
        title: "My Bookings",
        variant: CustomAppBarVariant.standard,
        showNotificationBadge: true,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            BookingTabsWidget(
              selectedIndex: _selectedTabIndex,
              onTabChanged: _onTabChanged,
              upcomingCount: _upcomingCount,
              pastCount: _pastCount,
            ),
            BookingSearchWidget(
              onSearchChanged: _onSearchChanged,
              onFilterPressed: _showFilterOptions,
            ),
            Expanded(
              child: _isLoading ? _buildLoadingState() : _buildBookingsList(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        currentIndex: _bottomNavIndex,
        onTap: _onBottomNavTap,
        showBadge: true,
      ),
    );
  }

  Widget _buildBookingsList() {
    final filteredBookings = _filteredBookings;

    if (filteredBookings.isEmpty) {
      return EmptyBookingsWidget(
        isUpcoming: _selectedTabIndex == 0,
        onBrowseServices: () =>
            Navigator.pushNamed(context, '/service-category-listing'),
      );
    }

    return RefreshIndicator(
      onRefresh: _onRefresh,
      color: AppTheme.accentGreen,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: filteredBookings.length,
        itemBuilder: (context, index) {
          final booking = filteredBookings[index];
          return BookingCardWidget(
            booking: booking,
            isUpcoming: _selectedTabIndex == 0,
            onTap: () => _onBookingTap(booking),
            onReschedule: () => _onReschedule(booking),
            onCancel: () => _onCancel(booking),
            onContact: () => _onContact(booking),
            onRate: () => _onRate(booking),
            onRebook: () => _onRebook(booking),
            onDownload: () => _onDownloadInvoice(booking),
          );
        },
      ),
    );
  }

  Widget _buildLoadingState() {
    return ListView.builder(
      itemCount: 3,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
          height: 20.h,
          decoration: BoxDecoration(
            color: AppTheme.mediumGray.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: CircularProgressIndicator(
              color: AppTheme.accentGreen,
            ),
          ),
        );
      },
    );
  }

  void _onTabChanged(int index) {
    setState(() {
      _selectedTabIndex = index;
    });
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _bottomNavIndex = index;
    });

    // Navigate to respective screens
    switch (index) {
      case 0:
        Navigator.pushNamed(context, '/home-dashboard');
        break;
      case 1:
        Navigator.pushNamed(context, '/service-category-listing');
        break;
      case 2:
        // Already on bookings screen
        break;
      case 3:
        Navigator.pushNamed(context, '/user-profile');
        break;
    }
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
  }

  Future<void> _onRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isRefreshing = false;
    });
  }

  void _showFilterOptions() {
    // Filter options are handled in BookingSearchWidget
  }

  void _onBookingTap(Map<String, dynamic> booking) {
    _showBookingDetails(booking);
  }

  void _onReschedule(Map<String, dynamic> booking) {
    _showSnackBar("Reschedule booking ${booking["bookingId"]}");
  }

  void _onCancel(Map<String, dynamic> booking) {
    _showCancelDialog(booking);
  }

  void _onContact(Map<String, dynamic> booking) {
    _showContactOptions(booking);
  }

  void _onRate(Map<String, dynamic> booking) {
    _showRatingDialog(booking);
  }

  void _onRebook(Map<String, dynamic> booking) {
    Navigator.pushNamed(context, '/service-category-listing');
  }

  void _onDownloadInvoice(Map<String, dynamic> booking) {
    _showSnackBar("Downloading invoice for ${booking["bookingId"]}");
  }

  void _showBookingDetails(Map<String, dynamic> booking) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: theme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        minChildSize: 0.5,
        builder: (context, scrollController) => Container(
          padding: EdgeInsets.all(6.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 12.w,
                  height: 0.5.h,
                  decoration: BoxDecoration(
                    color: AppTheme.mediumGray,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              SizedBox(height: 3.h),
              Text(
                "Booking Details",
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2.h),
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailRow(
                          "Service", booking["serviceName"] as String),
                      _buildDetailRow(
                          "Provider", booking["providerName"] as String),
                      _buildDetailRow(
                          "Date", _formatDate(booking["date"] as String)),
                      _buildDetailRow("Time", booking["time"] as String),
                      _buildDetailRow("Status", booking["status"] as String),
                      _buildDetailRow("Price", booking["price"] as String),
                      _buildDetailRow(
                          "Booking ID", booking["bookingId"] as String),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 25.w,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.mediumGray,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showCancelDialog(Map<String, dynamic> booking) {
    final theme = Theme.of(context);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: theme.colorScheme.surface,
        title: Text(
          "Cancel Booking",
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          "Are you sure you want to cancel this booking? This action cannot be undone.",
          style: theme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Keep Booking"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar("Booking ${booking["bookingId"]} cancelled");
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorRed,
              foregroundColor: AppTheme.pureWhite,
            ),
            child: const Text("Cancel Booking"),
          ),
        ],
      ),
    );
  }

  void _showContactOptions(Map<String, dynamic> booking) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: theme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(6.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Contact ${booking["providerName"]}",
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 3.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'phone',
                color: AppTheme.accentGreen,
                size: 24,
              ),
              title: const Text("Call Provider"),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar("Calling ${booking["providerName"]}");
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'message',
                color: AppTheme.infoBlue,
                size: 24,
              ),
              title: const Text("Send Message"),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar("Opening chat with ${booking["providerName"]}");
              },
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  void _showRatingDialog(Map<String, dynamic> booking) {
    final theme = Theme.of(context);
    int rating = 5;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          backgroundColor: theme.colorScheme.surface,
          title: Text(
            "Rate Service",
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "How was your experience with ${booking["serviceName"]}?",
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 2.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return GestureDetector(
                    onTap: () => setState(() => rating = index + 1),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 1.w),
                      child: CustomIconWidget(
                        iconName: index < rating ? 'star' : 'star_border',
                        color: AppTheme.warningAmber,
                        size: 32,
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _showSnackBar("Thank you for rating! $rating stars given.");
              },
              child: const Text("Submit Rating"),
            ),
          ],
        ),
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.accentGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  String _formatDate(String dateString) {
    final date = DateTime.parse(dateString);
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return "${months[date.month - 1]} ${date.day}, ${date.year}";
  }
}
