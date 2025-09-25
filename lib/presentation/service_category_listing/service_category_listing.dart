import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../models/service.dart';
import '../../models/service_category.dart';
import '../../presentation/booking_confirmation/booking_confirmation_screen.dart';
import '../../services/servanza_service.dart';
import './widgets/category_header_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/filter_bottom_sheet_widget.dart';
import './widgets/loading_skeleton_widget.dart';
import './widgets/minimum_order_banner_widget.dart';
import './widgets/service_card_widget.dart';
import './widgets/sort_fab_widget.dart';

class ServiceCategoryListing extends StatefulWidget {
  const ServiceCategoryListing({super.key});

  @override
  State<ServiceCategoryListing> createState() => _ServiceCategoryListingState();
}

class _ServiceCategoryListingState extends State<ServiceCategoryListing> {
  bool _isLoading = true;
  bool _isRefreshing = false;
  String _currentSort = 'rating';
  Map<String, dynamic> _currentFilters = {};
  List<Service> _services = [];
  List<Service> _filteredServices = [];
  ServiceCategory? _categoryData;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  final _servanzaService = ServanzaService.instance;

  @override
  void initState() {
    super.initState();
    _loadServices();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text;
      _applyFiltersAndSort();
    });
  }

  Future<void> _loadServices() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Load all services initially - in real app this would be category-specific
      final services = await _servanzaService.getServices(
        sortBy: _currentSort,
        ascending: _currentSort == 'starting_price',
      );

      // Get first category for header display
      final categories = await _servanzaService.getServiceCategories();

      setState(() {
        _services = services;
        _categoryData = categories.isNotEmpty ? categories.first : null;
        _applyFiltersAndSort();
        _isLoading = false;
      });
    } catch (error) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        Fluttertoast.showToast(
          msg: "Failed to load services: $error",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    }
  }

  Future<void> _refreshServices() async {
    setState(() {
      _isRefreshing = true;
    });

    try {
      final services = await _servanzaService.getServices(
        sortBy: _currentSort,
        ascending: _currentSort == 'starting_price',
      );

      setState(() {
        _services = services;
        _applyFiltersAndSort();
        _isRefreshing = false;
      });

      Fluttertoast.showToast(
        msg: "Services updated successfully",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppTheme.accentGreen,
        textColor: AppTheme.primaryBlack,
      );
    } catch (error) {
      setState(() {
        _isRefreshing = false;
      });
      if (mounted) {
        Fluttertoast.showToast(
          msg: "Failed to refresh services",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    }
  }

  void _applyFiltersAndSort() {
    List<Service> filtered = List.from(_services);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((service) {
        final name = service.name.toLowerCase();
        return name.contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Apply filters
    if (_currentFilters.isNotEmpty) {
      filtered = filtered.where((service) {
        bool matches = true;

        // Price filter
        if (_currentFilters.containsKey('minPrice') &&
            _currentFilters.containsKey('maxPrice')) {
          final price = service.startingPrice;
          final minPrice = _currentFilters['minPrice'] as double;
          final maxPrice = _currentFilters['maxPrice'] as double;
          matches = matches && price >= minPrice && price <= maxPrice;
        }

        // Rating filter
        if (_currentFilters.containsKey('minRating')) {
          final rating = service.rating;
          final minRating = _currentFilters['minRating'] as double;
          matches = matches && rating >= minRating;
        }

        // Availability filter
        if (_currentFilters.containsKey('availability') &&
            _currentFilters['availability'] != 'all') {
          final availability = service.availability;
          matches = matches && availability == _currentFilters['availability'];
        }

        // Service type filter
        if (_currentFilters.containsKey('serviceType') &&
            _currentFilters['serviceType'] != 'all') {
          final serviceType = service.serviceType;
          matches = matches && serviceType == _currentFilters['serviceType'];
        }

        return matches;
      }).toList();
    }

    // Apply sorting
    switch (_currentSort) {
      case 'starting_price':
        filtered.sort((a, b) => a.startingPrice.compareTo(b.startingPrice));
        break;
      case 'price_high':
        filtered.sort((a, b) => b.startingPrice.compareTo(a.startingPrice));
        break;
      case 'rating':
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'availability':
        final availabilityOrder = {'today': 0, 'tomorrow': 1, 'week': 2};
        filtered.sort((a, b) {
          final orderA = availabilityOrder[a.availability] ?? 3;
          final orderB = availabilityOrder[b.availability] ?? 3;
          return orderA.compareTo(orderB);
        });
        break;
      default: // popularity
        filtered.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
        break;
    }

    setState(() {
      _filteredServices = filtered;
    });
  }

  void _onServiceTap(Service service) {
    // Navigate to service detail page
    Fluttertoast.showToast(
      msg: "Opening ${service.name}",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.accentGreen,
      textColor: AppTheme.primaryBlack,
    );
  }

  void _onBookNow(Service service) {
    // Navigate to booking confirmation screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BookingConfirmationScreen(service: service),
      ),
    );
  }

  void _onToggleFavorite(Service service) {
    setState(() {
      // In real app, this would update the backend
      // For now, just show toast
    });

    Fluttertoast.showToast(
      msg: "Added to favorites", // In real app, toggle based on current state
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.accentGreen,
      textColor: AppTheme.primaryBlack,
    );
  }

  void _onShareService(Service service) {
    Fluttertoast.showToast(
      msg: "Sharing ${service.name}",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.accentGreen,
      textColor: AppTheme.primaryBlack,
    );
  }

  void _onViewReviews(Service service) {
    Fluttertoast.showToast(
      msg: "Viewing reviews for ${service.name}",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.accentGreen,
      textColor: AppTheme.primaryBlack,
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => SizedBox(
        height: 80.h,
        child: FilterBottomSheetWidget(
          currentFilters: _currentFilters,
          onFiltersApplied: (filters) {
            setState(() {
              _currentFilters = filters;
              _applyFiltersAndSort();
            });
          },
        ),
      ),
    );
  }

  void _onSortChanged(String sortType) {
    setState(() {
      _currentSort = sortType;
      _applyFiltersAndSort();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppTheme.primaryBlack : AppTheme.pureWhite,
      appBar: _buildAppBar(theme),
      body: Column(
        children: [
          // Minimum Order Banner
          const MinimumOrderBannerWidget(),
          if (_categoryData != null)
            CategoryHeaderWidget(category: _categoryData!),
          _buildSearchBar(theme),
          Expanded(
            child: _buildBody(),
          ),
        ],
      ),
      floatingActionButton: SortFabWidget(
        currentSort: _currentSort,
        onSortChanged: _onSortChanged,
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(ThemeData theme) {
    return AppBar(
      backgroundColor: theme.scaffoldBackgroundColor,
      foregroundColor: theme.textTheme.bodyLarge?.color,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
        icon: CustomIconWidget(
          iconName: 'arrow_back_ios_new',
          color: theme.textTheme.bodyLarge?.color ?? AppTheme.primaryBlack,
          size: 20,
        ),
        onPressed: () => Navigator.pop(context),
      ),
      title: Row(
        children: [
          // Add Servanza logo
          Image.asset(
            'assets/images/Servanza_Pictorial-1755448532736.png',
            height: 32,
            width: 32,
          ),
          SizedBox(width: 2.w),
          Text(
            'Servanza Services',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.accentGreen,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Stack(
            children: [
              CustomIconWidget(
                iconName: 'filter_list',
                color:
                    theme.textTheme.bodyLarge?.color ?? AppTheme.primaryBlack,
                size: 24,
              ),
              if (_currentFilters.isNotEmpty)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppTheme.accentGreen,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
          onPressed: _showFilterBottomSheet,
        ),
      ],
    );
  }

  Widget _buildSearchBar(ThemeData theme) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(
          bottom: BorderSide(
            color: AppTheme.mediumGray.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppTheme.mediumGray.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search services...',
            hintStyle: theme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.mediumGray,
            ),
            prefixIcon: CustomIconWidget(
              iconName: 'search',
              color: AppTheme.mediumGray,
              size: 20,
            ),
            suffixIcon: _searchQuery.isNotEmpty
                ? IconButton(
                    icon: CustomIconWidget(
                      iconName: 'clear',
                      color: AppTheme.mediumGray,
                      size: 20,
                    ),
                    onPressed: () {
                      _searchController.clear();
                    },
                  )
                : null,
            border: InputBorder.none,
            contentPadding:
                EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          ),
          style: theme.textTheme.bodyMedium,
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const LoadingSkeletonWidget();
    }

    if (_filteredServices.isEmpty) {
      return EmptyStateWidget(
        onRetry: () {
          setState(() {
            _currentFilters.clear();
            _searchController.clear();
            _applyFiltersAndSort();
          });
        },
      );
    }

    return RefreshIndicator(
      onRefresh: _refreshServices,
      color: AppTheme.accentGreen,
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: ListView.builder(
        padding: EdgeInsets.only(bottom: 10.h),
        itemCount: _filteredServices.length,
        itemBuilder: (context, index) {
          final service = _filteredServices[index];
          return ServiceCardWidget(
            service: service,
            onTap: () => _onServiceTap(service),
            onBookNow: () => _onBookNow(service),
            onFavorite: () => _onToggleFavorite(service),
            onShare: () => _onShareService(service),
            onViewReviews: () => _onViewReviews(service),
          );
        },
      ),
    );
  }
}
