class Booking {
  final String id;
  final String serviceId;
  final String pricingId;
  final String customerName;
  final String customerPhone;
  final String? customerEmail;
  final String serviceAddress;
  final DateTime bookingDate;
  final String? bookingTime;
  final double totalAmount;
  final String status;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Booking({
    required this.id,
    required this.serviceId,
    required this.pricingId,
    required this.customerName,
    required this.customerPhone,
    this.customerEmail,
    required this.serviceAddress,
    required this.bookingDate,
    this.bookingTime,
    required this.totalAmount,
    required this.status,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'] ?? '',
      serviceId: json['service_id'] ?? '',
      pricingId: json['pricing_id'] ?? '',
      customerName: json['customer_name'] ?? '',
      customerPhone: json['customer_phone'] ?? '',
      customerEmail: json['customer_email'],
      serviceAddress: json['service_address'] ?? '',
      bookingDate: DateTime.parse(
          json['booking_date'] ?? DateTime.now().toIso8601String()),
      bookingTime: json['booking_time'],
      totalAmount: (json['total_amount'] ?? 0).toDouble(),
      status: json['status'] ?? 'pending',
      notes: json['notes'],
      createdAt: DateTime.parse(
          json['created_at'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(
          json['updated_at'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'service_id': serviceId,
      'pricing_id': pricingId,
      'customer_name': customerName,
      'customer_phone': customerPhone,
      'customer_email': customerEmail,
      'service_address': serviceAddress,
      'booking_date': bookingDate.toIso8601String().split('T')[0],
      'booking_time': bookingTime,
      'total_amount': totalAmount,
      'status': status,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
