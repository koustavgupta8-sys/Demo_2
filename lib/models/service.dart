class Service {
  final String id;
  final String categoryId;
  final String name;
  final String subtitle;
  final String description;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final double startingPrice;
  final String availability;
  final String serviceType;
  final bool isFeatured;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<ServicePricing> pricingTiers;

  const Service({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.subtitle,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.startingPrice,
    required this.availability,
    required this.serviceType,
    this.isFeatured = false,
    this.isActive = true,
    required this.createdAt,
    required this.updatedAt,
    this.pricingTiers = const [],
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    List<ServicePricing> pricing = [];
    if (json['service_pricing'] != null) {
      pricing = (json['service_pricing'] as List)
          .map((tier) => ServicePricing.fromJson(tier))
          .toList();
    }

    return Service(
      id: json['id'] ?? '',
      categoryId: json['category_id'] ?? '',
      name: json['name'] ?? '',
      subtitle: json['subtitle'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      reviewCount: json['review_count'] ?? 0,
      startingPrice: (json['starting_price'] ?? 0).toDouble(),
      availability: json['availability'] ?? 'week',
      serviceType: json['service_type'] ?? 'basic',
      isFeatured: json['is_featured'] ?? false,
      isActive: json['is_active'] ?? true,
      createdAt: DateTime.parse(
          json['created_at'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(
          json['updated_at'] ?? DateTime.now().toIso8601String()),
      pricingTiers: pricing,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category_id': categoryId,
      'name': name,
      'subtitle': subtitle,
      'description': description,
      'image_url': imageUrl,
      'rating': rating,
      'review_count': reviewCount,
      'starting_price': startingPrice,
      'availability': availability,
      'service_type': serviceType,
      'is_featured': isFeatured,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}

class ServicePricing {
  final String id;
  final String serviceId;
  final String tierName;
  final double price;
  final String description;
  final bool isDefault;
  final DateTime createdAt;

  const ServicePricing({
    required this.id,
    required this.serviceId,
    required this.tierName,
    required this.price,
    required this.description,
    this.isDefault = false,
    required this.createdAt,
  });

  factory ServicePricing.fromJson(Map<String, dynamic> json) {
    return ServicePricing(
      id: json['id'] ?? '',
      serviceId: json['service_id'] ?? '',
      tierName: json['tier_name'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      description: json['description'] ?? '',
      isDefault: json['is_default'] ?? false,
      createdAt: DateTime.parse(
          json['created_at'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'service_id': serviceId,
      'tier_name': tierName,
      'price': price,
      'description': description,
      'is_default': isDefault,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
