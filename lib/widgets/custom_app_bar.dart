import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum CustomAppBarVariant {
  standard,
  search,
  profile,
  back,
}

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final CustomAppBarVariant variant;
  final List<Widget>? actions;
  final VoidCallback? onBackPressed;
  final VoidCallback? onSearchPressed;
  final VoidCallback? onProfilePressed;
  final bool showNotificationBadge;
  final String? searchHint;

  const CustomAppBar({
    super.key,
    required this.title,
    this.variant = CustomAppBarVariant.standard,
    this.actions,
    this.onBackPressed,
    this.onSearchPressed,
    this.onProfilePressed,
    this.showNotificationBadge = false,
    this.searchHint,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AppBar(
      backgroundColor:
          isDark ? const Color(0xFF000000) : const Color(0xFFFFFFFF),
      foregroundColor:
          isDark ? const Color(0xFFFFFFFF) : const Color(0xFF000000),
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: _buildLeading(context),
      title: _buildTitle(context),
      actions: _buildActions(context),
      bottom: variant == CustomAppBarVariant.search
          ? _buildSearchBottom(context)
          : null,
    );
  }

  Widget? _buildLeading(BuildContext context) {
    switch (variant) {
      case CustomAppBarVariant.back:
        return IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: onBackPressed ?? () => Navigator.pop(context),
          tooltip: 'Back',
        );
      case CustomAppBarVariant.profile:
        return IconButton(
          icon: Stack(
            children: [
              const CircleAvatar(
                radius: 16,
                backgroundColor: Color(0xFF00B050),
                child: Icon(
                  Icons.person,
                  size: 18,
                  color: Color(0xFF000000),
                ),
              ),
              if (showNotificationBadge)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xFFDC3545),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
          onPressed: onProfilePressed ??
              () => Navigator.pushNamed(context, '/user-profile'),
          tooltip: 'Profile',
        );
      default:
        return null;
    }
  }

  Widget _buildTitle(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: theme.appBarTheme.foregroundColor,
        letterSpacing: 0.15,
      ),
    );
  }

  List<Widget>? _buildActions(BuildContext context) {
    final theme = Theme.of(context);
    final defaultActions = <Widget>[];

    switch (variant) {
      case CustomAppBarVariant.standard:
        defaultActions.addAll([
          IconButton(
            icon: const Icon(Icons.search, size: 24),
            onPressed: onSearchPressed ??
                () => Navigator.pushNamed(context, '/service-category-listing'),
            tooltip: 'Search Services',
          ),
          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.notifications_outlined, size: 24),
                if (showNotificationBadge)
                  Positioned(
                    right: 2,
                    top: 2,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFFDC3545),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: () => Navigator.pushNamed(context, '/my-bookings'),
            tooltip: 'Notifications',
          ),
        ]);
        break;
      case CustomAppBarVariant.search:
        defaultActions.addAll([
          IconButton(
            icon: const Icon(Icons.filter_list, size: 24),
            onPressed: () {
              // Show filter bottom sheet
              showModalBottomSheet(
                context: context,
                backgroundColor: theme.colorScheme.surface,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (context) => Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Filter Services',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Filter options would go here
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Apply Filters'),
                      ),
                    ],
                  ),
                ),
              );
            },
            tooltip: 'Filter',
          ),
        ]);
        break;
      case CustomAppBarVariant.profile:
        defaultActions.addAll([
          IconButton(
            icon: const Icon(Icons.settings_outlined, size: 24),
            onPressed: () => Navigator.pushNamed(context, '/user-profile'),
            tooltip: 'Settings',
          ),
        ]);
        break;
      default:
        break;
    }

    if (actions != null) {
      defaultActions.addAll(actions!);
    }

    return defaultActions.isNotEmpty ? defaultActions : null;
  }

  PreferredSizeWidget? _buildSearchBottom(BuildContext context) {
    final theme = Theme.of(context);

    return PreferredSize(
      preferredSize: const Size.fromHeight(60),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: const Color(0xFF1A1A1A),
              width: 1,
            ),
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: searchHint ?? 'Search for services...',
              hintStyle: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF808080),
              ),
              prefixIcon: const Icon(
                Icons.search,
                color: Color(0xFF808080),
                size: 20,
              ),
              suffixIcon: IconButton(
                icon: const Icon(
                  Icons.mic_outlined,
                  color: Color(0xFF00B050),
                  size: 20,
                ),
                onPressed: () {
                  // Voice search functionality
                },
              ),
              border: InputBorder.none,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
            onSubmitted: (value) {
              if (value.isNotEmpty) {
                Navigator.pushNamed(context, '/service-category-listing');
              }
            },
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
        kToolbarHeight + (variant == CustomAppBarVariant.search ? 60 : 0),
      );
}
