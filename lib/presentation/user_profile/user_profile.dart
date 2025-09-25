import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../../widgets/custom_icon_widget.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  int _currentBottomNavIndex = 3; // Profile tab active

  // Mock user data
  final Map<String, dynamic> _userData = {
    "name": "Sarah Johnson",
    "email": "sarah.johnson@email.com",
    "memberSince": "January 2023",
    "avatar": "https://images.unsplash.com/photo-1494790108755-2616b612b786?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D",
  };

  // Mock user stats
  final Map<String, dynamic> _userStats = {
    "totalBookings": 47,
    "completedBookings": 44,
    "cancelledBookings": 3,
    "totalSpent": 12450.0,
    "savedAmount": 2340.0,
    "loyaltyPoints": 850,
  };

  // Mock loyalty card data
  final Map<String, dynamic> _loyaltyData = {
    "tier": "Gold Member",
    "points": 850,
    "nextTierPoints": 1500,
    "benefits": [
      "15% off on all services",
      "Priority booking",
      "Free cancellation",
      "24/7 support"
    ],
  };

  // Mock referral data
  final Map<String, dynamic> _referralData = {
    "code": "SARAH2024",
    "referrals": 8,
    "earnings": 400.0,
    "shareUrl": "https://servanza.com/ref/SARAH2024",
  };

  // Settings sections data
  final List<Map<String, dynamic>> _accountSettings = [
    {
      "title": "Edit Profile",
      "icon": Icons.person_outline,
      "action": "edit_profile",
    },
    {
      "title": "Payment Methods",
      "icon": Icons.payment,
      "action": "payment_methods",
    },
    {
      "title": "Address Book",
      "icon": Icons.location_on_outlined,
      "action": "address_book",
    },
    {
      "title": "Notification Settings",
      "icon": Icons.notifications_outlined,
      "action": "notifications",
    },
  ];

  final List<Map<String, dynamic>> _supportSettings = [
    {
      "title": "Help Center",
      "icon": Icons.help_outline,
      "action": "help_center",
    },
    {
      "title": "Contact Support",
      "icon": Icons.support_agent,
      "action": "contact_support",
    },
    {
      "title": "Report Issue",
      "icon": Icons.bug_report_outlined,
      "action": "report_issue",
    },
  ];

  final List<Map<String, dynamic>> _appSettings = [
    {
      "title": "Terms of Service",
      "icon": Icons.description_outlined,
      "action": "terms",
    },
    {
      "title": "Privacy Policy",
      "icon": Icons.privacy_tip_outlined,
      "action": "privacy",
    },
    {
      "title": "About",
      "icon": Icons.info_outline,
      "action": "about",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: _buildAppBar(),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Text('Profile'),
      elevation: 0,
      actions: [
        IconButton(
          icon: const Icon(Icons.more_vert),
          onPressed: () => _showOptionsMenu(),
        ),
      ],
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(2.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProfileHeader(),
          SizedBox(height: 3.h),
          _buildQuickStats(),
          SizedBox(height: 3.h),
          _buildSettingsSection("Account", _accountSettings),
          SizedBox(height: 2.h),
          _buildLoyaltyCard(),
          SizedBox(height: 3.h),
          _buildReferralSection(),
          SizedBox(height: 3.h),
          _buildSettingsSection("Support", _supportSettings),
          SizedBox(height: 2.h),
          _buildSettingsSection("Legal", _appSettings),
          SizedBox(height: 3.h),
          _buildSignOutButton(),
          SizedBox(height: 3.h),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 8.w,
            backgroundImage: NetworkImage(_userData["avatar"] ?? ""),
            backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _userData["name"] ?? "User",
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                SizedBox(height: 0.5.h),
                Text(
                  _userData["email"] ?? "email@example.com",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                SizedBox(height: 0.5.h),
                Text(
                  "Member since ${_userData["memberSince"] ?? "N/A"}",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _handleEditProfile(),
            icon: const Icon(Icons.edit_outlined),
            tooltip: "Edit Profile",
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Quick Stats",
            style: Theme.of(context).textTheme.titleLarge,
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  "Total Bookings",
                  "${_userStats["totalBookings"]}",
                  Icons.calendar_today,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  "Completed",
                  "${_userStats["completedBookings"]}",
                  Icons.check_circle_outline,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  "Total Spent",
                  "₹${_userStats["totalSpent"]}",
                  Icons.account_balance_wallet_outlined,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  "Loyalty Points",
                  "${_userStats["loyaltyPoints"]}",
                  Icons.star_outline,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String title, String value, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          size: 6.w,
          color: Theme.of(context).primaryColor,
        ),
        SizedBox(height: 1.h),
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 0.5.h),
        Text(
          title,
          style: Theme.of(context).textTheme.bodySmall,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildLoyaltyCard() {
    final tier = _loyaltyData["tier"] as String;
    final points = _loyaltyData["points"] as int;
    final nextTierPoints = _loyaltyData["nextTierPoints"] as int;
    final progress = points / nextTierPoints;

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).primaryColor,
            Theme.of(context).primaryColor.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).primaryColor.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                tier,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(
                Icons.card_membership,
                color: Colors.white,
                size: 6.w,
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Text(
            "$points Points",
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            "${nextTierPoints - points} points to next tier",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          SizedBox(height: 2.h),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.white.withOpacity(0.3),
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            minHeight: 0.8.h,
          ),
        ],
      ),
    );
  }

  Widget _buildReferralSection() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Refer & Earn",
            style: Theme.of(context).textTheme.titleLarge,
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Your Referral Code",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      _referralData["code"],
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _shareReferralCode(),
                icon: const Icon(Icons.share),
                label: const Text("Share"),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              Expanded(
                child: _buildReferralStat(
                  "Referrals",
                  "${_referralData["referrals"]}",
                  Icons.people_outline,
                ),
              ),
              Expanded(
                child: _buildReferralStat(
                  "Earnings",
                  "₹${_referralData["earnings"]}",
                  Icons.monetization_on_outlined,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReferralStat(String title, String value, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: Theme.of(context).primaryColor,
          size: 5.w,
        ),
        SizedBox(height: 1.h),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 0.5.h),
        Text(
          title,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildSettingsSection(String title, List<Map<String, dynamic>> settings) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(4.w, 4.w, 4.w, 2.w),
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          ...settings.map((setting) => _buildSettingItem(setting)).toList(),
        ],
      ),
    );
  }

  Widget _buildSettingItem(Map<String, dynamic> setting) {
    return ListTile(
      leading: Icon(
        setting["icon"] as IconData,
        color: Theme.of(context).primaryColor,
      ),
      title: Text(
        setting["title"] as String,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _handleSettingTap(setting["action"] as String),
      contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.5.h),
    );
  }

  Widget _buildSignOutButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () => _handleSignOut(),
        icon: const Icon(Icons.logout),
        label: const Text("Sign Out"),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 1.5.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return BottomNavigationBar(
      currentIndex: _currentBottomNavIndex,
      onTap: _onBottomNavTap,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: 'Search',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bookmark),
          label: 'Bookings',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }

  // Event Handlers
  void _handleEditProfile() {
    _showMessage("Edit Profile tapped");
  }

  void _handleSettingTap(String action) {
    _showMessage("$action tapped");
  }

  void _handleSignOut() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Sign Out"),
        content: const Text("Are you sure you want to sign out?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showMessage("Signed out successfully");
            },
            child: const Text("Sign Out"),
          ),
        ],
      ),
    );
  }

  void _shareReferralCode() {
    _showMessage("Sharing referral code: ${_referralData["code"]}");
  }

  void _showOptionsMenu() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () {
                Navigator.pop(context);
                _showMessage("Settings tapped");
              },
            ),
            ListTile(
              leading: const Icon(Icons.help),
              title: const Text("Help"),
              onTap: () {
                Navigator.pop(context);
                _showMessage("Help tapped");
              },
            ),
          ],
        ),
      ),
    );
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _currentBottomNavIndex = index;
    });
    _showMessage("Bottom nav tapped: $index");
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}