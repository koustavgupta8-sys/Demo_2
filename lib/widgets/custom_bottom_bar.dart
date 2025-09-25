import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum CustomBottomBarVariant {
  standard,
  withFab,
  minimal,
}

class CustomBottomBar extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;
  final CustomBottomBarVariant variant;
  final VoidCallback? onFabPressed;
  final bool showBadge;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.variant = CustomBottomBarVariant.standard,
    this.onFabPressed,
    this.showBadge = false,
  });

  @override
  State<CustomBottomBar> createState() => _CustomBottomBarState();
}

class _CustomBottomBarState extends State<CustomBottomBar>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  final List<_BottomNavItem> _navItems = [
    _BottomNavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      label: 'Home',
      route: '/home-dashboard',
    ),
    _BottomNavItem(
      icon: Icons.grid_view_outlined,
      activeIcon: Icons.grid_view,
      label: 'Services',
      route: '/service-category-listing',
    ),
    _BottomNavItem(
      icon: Icons.bookmark_outline,
      activeIcon: Icons.bookmark,
      label: 'Bookings',
      route: '/my-bookings',
    ),
    _BottomNavItem(
      icon: Icons.person_outline,
      activeIcon: Icons.person,
      label: 'Profile',
      route: '/user-profile',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    switch (widget.variant) {
      case CustomBottomBarVariant.withFab:
        return _buildWithFab(context, isDark);
      case CustomBottomBarVariant.minimal:
        return _buildMinimal(context, isDark);
      default:
        return _buildStandard(context, isDark);
    }
  }

  Widget _buildStandard(BuildContext context, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : const Color(0xFFFFFFFF),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: 70,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _navItems.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isActive = widget.currentIndex == index;

              return _buildNavItem(
                context,
                item,
                isActive,
                index,
                isDark,
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildWithFab(BuildContext context, bool isDark) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _buildStandard(context, isDark),
        Positioned(
          top: -28,
          left: MediaQuery.of(context).size.width / 2 - 28,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: FloatingActionButton(
              onPressed: () {
                _animationController.forward().then((_) {
                  _animationController.reverse();
                });
                if (widget.onFabPressed != null) {
                  widget.onFabPressed!();
                } else {
                  Navigator.pushNamed(context, '/service-category-listing');
                }
              },
              backgroundColor: const Color(0xFF00B050),
              foregroundColor: const Color(0xFF000000),
              elevation: 6,
              child: const Icon(Icons.add, size: 28),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMinimal(BuildContext context, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF000000) : const Color(0xFFFFFFFF),
        border: Border(
          top: BorderSide(
            color: const Color(0xFF1A1A1A).withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _navItems.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isActive = widget.currentIndex == index;

              return _buildMinimalNavItem(
                context,
                item,
                isActive,
                index,
                isDark,
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    _BottomNavItem item,
    bool isActive,
    int index,
    bool isDark,
  ) {
    return GestureDetector(
      onTap: () {
        widget.onTap(index);
        Navigator.pushNamed(context, item.route);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isActive
              ? const Color(0xFF00B050).withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    isActive ? item.activeIcon : item.icon,
                    key: ValueKey(isActive),
                    color: isActive
                        ? const Color(0xFF00B050)
                        : const Color(0xFF808080),
                    size: 24,
                  ),
                ),
                if (widget.showBadge && index == 2) // Bookings tab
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
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: isActive ? FontWeight.w500 : FontWeight.w400,
                color: isActive
                    ? const Color(0xFF00B050)
                    : const Color(0xFF808080),
              ),
              child: Text(item.label),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMinimalNavItem(
    BuildContext context,
    _BottomNavItem item,
    bool isActive,
    int index,
    bool isDark,
  ) {
    return GestureDetector(
      onTap: () {
        widget.onTap(index);
        Navigator.pushNamed(context, item.route);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF00B050) : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Stack(
          children: [
            Icon(
              isActive ? item.activeIcon : item.icon,
              color:
                  isActive ? const Color(0xFF000000) : const Color(0xFF808080),
              size: 24,
            ),
            if (widget.showBadge && index == 2) // Bookings tab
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
      ),
    );
  }
}

class _BottomNavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String route;

  const _BottomNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.route,
  });
}