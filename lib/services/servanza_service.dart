import '../models/booking.dart';
import '../models/service.dart';
import '../models/service_category.dart';
import './supabase_service.dart';

class ServanzaService {
  static ServanzaService? _instance;
  static ServanzaService get instance => _instance ??= ServanzaService._();
  ServanzaService._();

  final _client = SupabaseService.instance.client;

  // Service Categories Operations
  Future<List<ServiceCategory>> getServiceCategories() async {
    try {
      final response = await _client
          .from('service_categories')
          .select()
          .eq('is_active', true)
          .order('name');

      return response
          .map<ServiceCategory>((json) => ServiceCategory.fromJson(json))
          .toList();
    } catch (error) {
      throw Exception('Failed to fetch service categories: $error');
    }
  }

  Future<ServiceCategory?> getServiceCategory(String categoryId) async {
    try {
      final response = await _client
          .from('service_categories')
          .select()
          .eq('id', categoryId)
          .eq('is_active', true)
          .single();

      return ServiceCategory.fromJson(response);
    } catch (error) {
      throw Exception('Failed to fetch service category: $error');
    }
  }

  // Services Operations
  Future<List<Service>> getServices({
    String? categoryId,
    String? searchQuery,
    String? availability,
    String? serviceType,
    double? minPrice,
    double? maxPrice,
    double? minRating,
    bool? isFeatured,
    String sortBy = 'rating',
    bool ascending = false,
    int? limit,
  }) async {
    try {
      var query = _client
          .from('services')
          .select('*, service_pricing(*)')
          .eq('is_active', true);

      // Apply filters
      if (categoryId != null) {
        query = query.eq('category_id', categoryId);
      }

      if (searchQuery != null && searchQuery.isNotEmpty) {
        query = query.ilike('name', '%$searchQuery%');
      }

      if (availability != null && availability != 'all') {
        query = query.eq('availability', availability);
      }

      if (serviceType != null && serviceType != 'all') {
        query = query.eq('service_type', serviceType);
      }

      if (minPrice != null) {
        query = query.gte('starting_price', minPrice);
      }

      if (maxPrice != null) {
        query = query.lte('starting_price', maxPrice);
      }

      if (minRating != null) {
        query = query.gte('rating', minRating);
      }

      if (isFeatured != null && isFeatured) {
        query = query.eq('is_featured', true);
      }

      // Apply sorting
      final response = await query.order(sortBy, ascending: ascending);

      if (limit != null) {
        final limitedResponse = response.take(limit).toList();
        return limitedResponse
            .map<Service>((json) => Service.fromJson(json))
            .toList();
      }

      return response.map<Service>((json) => Service.fromJson(json)).toList();
    } catch (error) {
      throw Exception('Failed to fetch services: $error');
    }
  }

  Future<Service?> getService(String serviceId) async {
    try {
      final response = await _client
          .from('services')
          .select('*, service_pricing(*)')
          .eq('id', serviceId)
          .eq('is_active', true)
          .single();

      return Service.fromJson(response);
    } catch (error) {
      throw Exception('Failed to fetch service: $error');
    }
  }

  Future<List<Service>> getFeaturedServices() async {
    try {
      final response = await _client
          .from('services')
          .select('*, service_pricing(*)')
          .eq('is_active', true)
          .eq('is_featured', true)
          .order('rating', ascending: false)
          .limit(6);

      return response.map<Service>((json) => Service.fromJson(json)).toList();
    } catch (error) {
      throw Exception('Failed to fetch featured services: $error');
    }
  }

  Future<List<Service>> getServicesByCategory(String categoryId) async {
    try {
      final response = await _client
          .from('services')
          .select('*, service_pricing(*)')
          .eq('category_id', categoryId)
          .eq('is_active', true)
          .order('rating', ascending: false);

      return response.map<Service>((json) => Service.fromJson(json)).toList();
    } catch (error) {
      throw Exception('Failed to fetch services by category: $error');
    }
  }

  // Service Pricing Operations
  Future<List<ServicePricing>> getServicePricing(String serviceId) async {
    try {
      final response = await _client
          .from('service_pricing')
          .select()
          .eq('service_id', serviceId)
          .order('is_default', ascending: false);

      return response
          .map<ServicePricing>((json) => ServicePricing.fromJson(json))
          .toList();
    } catch (error) {
      throw Exception('Failed to fetch service pricing: $error');
    }
  }

  // Booking Operations
  Future<Booking> createBooking({
    required String serviceId,
    required String pricingId,
    required String customerName,
    required String customerPhone,
    String? customerEmail,
    required String serviceAddress,
    required DateTime bookingDate,
    String? bookingTime,
    required double totalAmount,
    String? notes,
  }) async {
    try {
      final bookingData = {
        'service_id': serviceId,
        'pricing_id': pricingId,
        'customer_name': customerName,
        'customer_phone': customerPhone,
        'customer_email': customerEmail,
        'service_address': serviceAddress,
        'booking_date': bookingDate.toIso8601String().split('T')[0],
        'booking_time': bookingTime,
        'total_amount': totalAmount,
        'notes': notes,
        'status': 'pending',
      };

      final response =
          await _client.from('bookings').insert(bookingData).select().single();

      return Booking.fromJson(response);
    } catch (error) {
      throw Exception('Failed to create booking: $error');
    }
  }

  Future<List<Booking>> getBookings({
    String? customerPhone,
    String? status,
    int? limit,
  }) async {
    try {
      var query = _client.from('bookings').select();

      if (customerPhone != null) {
        query = query.eq('customer_phone', customerPhone);
      }

      if (status != null && status != 'all') {
        query = query.eq('status', status);
      }

      final response =
          await query.order('created_at', ascending: false).limit(limit ?? 50);

      return response.map<Booking>((json) => Booking.fromJson(json)).toList();
    } catch (error) {
      throw Exception('Failed to fetch bookings: $error');
    }
  }

  Future<Booking> updateBookingStatus(String bookingId, String status) async {
    try {
      final response = await _client
          .from('bookings')
          .update({
            'status': status,
            'updated_at': DateTime.now().toIso8601String()
          })
          .eq('id', bookingId)
          .select()
          .single();

      return Booking.fromJson(response);
    } catch (error) {
      throw Exception('Failed to update booking status: $error');
    }
  }

  // Statistics
  Future<Map<String, int>> getServiceStatistics() async {
    try {
      final categoriesCount = await _client
          .from('service_categories')
          .select()
          .eq('is_active', true)
          .count();

      final servicesCount =
          await _client.from('services').select().eq('is_active', true).count();

      final bookingsCount = await _client.from('bookings').select().count();

      return {
        'categories': categoriesCount.count ?? 0,
        'services': servicesCount.count ?? 0,
        'bookings': bookingsCount.count ?? 0,
      };
    } catch (error) {
      throw Exception('Failed to fetch statistics: $error');
    }
  }
}
