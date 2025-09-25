import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../models/booking.dart';
import '../../models/service.dart';
import '../../services/servanza_service.dart';

class BookingConfirmationScreen extends StatefulWidget {
  final Service service;

  const BookingConfirmationScreen({
    super.key,
    required this.service,
  });

  @override
  State<BookingConfirmationScreen> createState() =>
      _BookingConfirmationScreenState();
}

class _BookingConfirmationScreenState extends State<BookingConfirmationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _notesController = TextEditingController();

  ServicePricing? _selectedPricing;
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _selectedTime = TimeOfDay.now();
  bool _isLoading = false;

  final _servanzaService = ServanzaService.instance;

  @override
  void initState() {
    super.initState();
    _selectedPricing = widget.service.pricingTiers.isNotEmpty
        ? widget.service.pricingTiers.firstWhere((pricing) => pricing.isDefault,
            orElse: () => widget.service.pricingTiers.first)
        : null;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: _selectedDate,
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(const Duration(days: 90)),
        builder: (context, child) {
          return Theme(
              data: Theme.of(context).copyWith(
                  colorScheme: Theme.of(context)
                      .colorScheme
                      .copyWith(primary: AppTheme.accentGreen)),
              child: child!);
        });

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
        context: context,
        initialTime: _selectedTime,
        builder: (context, child) {
          return Theme(
              data: Theme.of(context).copyWith(
                  colorScheme: Theme.of(context)
                      .colorScheme
                      .copyWith(primary: AppTheme.accentGreen)),
              child: child!);
        });

    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  Future<void> _confirmBooking() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedPricing == null) {
      Fluttertoast.showToast(
          msg: "Please select a pricing option",
          backgroundColor: Colors.red,
          textColor: Colors.white);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final booking = await _servanzaService.createBooking(
          serviceId: widget.service.id,
          pricingId: _selectedPricing!.id,
          customerName: _nameController.text.trim(),
          customerPhone: _phoneController.text.trim(),
          customerEmail: _emailController.text.trim().isEmpty
              ? null
              : _emailController.text.trim(),
          serviceAddress: _addressController.text.trim(),
          bookingDate: _selectedDate,
          bookingTime:
              '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}',
          totalAmount: _selectedPricing!.price,
          notes: _notesController.text.trim().isEmpty
              ? null
              : _notesController.text.trim());

      // Show success dialog
      _showBookingSuccessDialog(booking);
    } catch (error) {
      Fluttertoast.showToast(
          msg: "Booking failed: $error",
          backgroundColor: Colors.red,
          textColor: Colors.white,
          toastLength: Toast.LENGTH_LONG);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showBookingSuccessDialog(Booking booking) {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
                backgroundColor: Theme.of(context).colorScheme.surface,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: AppTheme.accentGreen, width: 2)),
                title: Row(children: [
                  Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          color: AppTheme.accentGreen, shape: BoxShape.circle),
                      child: CustomIconWidget(
                          iconName: 'check',
                          color: AppTheme.primaryBlack,
                          size: 20)),
                  SizedBox(width: 3.w),
                  Text('Booking Confirmed!',
                      style: TextStyle(
                          color: AppTheme.accentGreen,
                          fontWeight: FontWeight.w700)),
                ]),
                content: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your booking has been successfully created.',
                          style: Theme.of(context).textTheme.bodyMedium),
                      SizedBox(height: 2.h),
                      Container(
                          padding: EdgeInsets.all(3.w),
                          decoration: BoxDecoration(
                              color:
                                  AppTheme.accentGreen.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: AppTheme.accentGreen
                                      .withValues(alpha: 0.3))),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                    'Booking ID: ${booking.id.substring(0, 8)}...',
                                    style:
                                        Theme.of(context).textTheme.bodySmall),
                                Text('Service: ${widget.service.name}',
                                    style:
                                        Theme.of(context).textTheme.bodySmall),
                                Text(
                                    'Date: ${booking.bookingDate.day}/${booking.bookingDate.month}/${booking.bookingDate.year}',
                                    style:
                                        Theme.of(context).textTheme.bodySmall),
                                Text(
                                    'Amount: ₹${booking.totalAmount.toStringAsFixed(0)}',
                                    style:
                                        Theme.of(context).textTheme.bodySmall),
                              ])),
                    ]),
                actions: [
                  TextButton(
                      onPressed: () {
                        Navigator.of(context).pop(); // Close dialog
                        Navigator.of(context).pop(); // Go back to services
                      },
                      child: Text('Done',
                          style: TextStyle(
                              color: AppTheme.accentGreen,
                              fontWeight: FontWeight.w600))),
                ]));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
        backgroundColor: isDark ? AppTheme.primaryBlack : AppTheme.pureWhite,
        appBar: AppBar(
            backgroundColor: theme.scaffoldBackgroundColor,
            foregroundColor: theme.textTheme.bodyLarge?.color,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            leading: IconButton(
                icon: CustomIconWidget(
                    iconName: 'arrow_back_ios_new',
                    color: theme.textTheme.bodyLarge?.color ??
                        AppTheme.primaryBlack,
                    size: 20),
                onPressed: () => Navigator.pop(context)),
            title: Row(children: [
              Image.asset('assets/images/Servanza_Pictorial-1755448532736.png',
                  height: 28, width: 28),
              SizedBox(width: 2.w),
              Text('Book Service',
                  style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.accentGreen)),
            ])),
        body: Column(children: [
          Expanded(
              child: SingleChildScrollView(
                  padding: EdgeInsets.all(4.w),
                  child: Form(
                      key: _formKey,
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Service summary card
                            _buildServiceSummaryCard(theme, isDark),
                            SizedBox(height: 3.h),

                            // Pricing selection
                            _buildPricingSection(theme, isDark),
                            SizedBox(height: 3.h),

                            // Customer information
                            _buildCustomerInfoSection(theme, isDark),
                            SizedBox(height: 3.h),

                            // Booking date and time
                            _buildDateTimeSection(theme, isDark),
                            SizedBox(height: 3.h),

                            // Additional notes
                            _buildNotesSection(theme, isDark),
                          ])))),

          // Booking summary and confirm button
          _buildBottomSection(theme, isDark),
        ]));
  }

  Widget _buildServiceSummaryCard(ThemeData theme, bool isDark) {
    return Container(
        width: double.infinity,
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
            color: isDark ? AppTheme.primaryBlack : AppTheme.pureWhite,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
                color: AppTheme.accentGreen.withValues(alpha: 0.3), width: 1.5),
            boxShadow: [
              BoxShadow(
                  color: AppTheme.accentGreen.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4)),
            ]),
        child: Row(children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CustomImageWidget(
                  imageUrl: widget.service.imageUrl ?? '',
                  height: 10.h, width: 20.w, fit: BoxFit.cover)),
          SizedBox(width: 4.w),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(widget.service.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppTheme.accentGreen)),
                SizedBox(height: 0.5.h),
                Text(widget.service.subtitle,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: AppTheme.mediumGray)),
                SizedBox(height: 1.h),
                Row(children: [
                  CustomIconWidget(
                      iconName: 'star', color: AppTheme.accentGreen, size: 14),
                  SizedBox(width: 1.w),
                  Text(
                      '${widget.service.rating} (${widget.service.reviewCount})',
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: AppTheme.mediumGray)),
                ]),
              ])),
        ]));
  }

  Widget _buildPricingSection(ThemeData theme, bool isDark) {
    if (widget.service.pricingTiers.isEmpty) {
      return Container();
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Select Pricing Option',
          style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? AppTheme.pureWhite : AppTheme.primaryBlack)),
      SizedBox(height: 2.h),
      ...widget.service.pricingTiers
          .map((pricing) => _buildPricingOption(theme, isDark, pricing))
          .toList(),
    ]);
  }

  Widget _buildPricingOption(
      ThemeData theme, bool isDark, ServicePricing pricing) {
    final isSelected = _selectedPricing?.id == pricing.id;

    return Container(
        margin: EdgeInsets.only(bottom: 2.h),
        decoration: BoxDecoration(
            color: isDark ? AppTheme.primaryBlack : AppTheme.pureWhite,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: isSelected
                    ? AppTheme.accentGreen
                    : AppTheme.mediumGray.withValues(alpha: 0.3),
                width: isSelected ? 2 : 1),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                        color: AppTheme.accentGreen.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4)),
                  ]
                : null),
        child: RadioListTile<ServicePricing>(
            value: pricing,
            groupValue: _selectedPricing,
            onChanged: (value) => setState(() => _selectedPricing = value),
            activeColor: AppTheme.accentGreen,
            title: Text(pricing.tierName,
                style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isSelected ? AppTheme.accentGreen : null)),
            subtitle: Text(pricing.description,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: AppTheme.mediumGray)),
            secondary: Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.accentGreen
                        : AppTheme.mediumGray.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8)),
                child: Text('₹${pricing.price.toStringAsFixed(0)}',
                    style: theme.textTheme.labelMedium?.copyWith(
                        color: isSelected
                            ? AppTheme.primaryBlack
                            : AppTheme.mediumGray,
                        fontWeight: FontWeight.w700)))));
  }

  Widget _buildCustomerInfoSection(ThemeData theme, bool isDark) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Customer Information',
          style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? AppTheme.pureWhite : AppTheme.primaryBlack)),
      SizedBox(height: 2.h),
      TextFormField(
          controller: _nameController,
          decoration: InputDecoration(
              labelText: 'Full Name',
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      BorderSide(color: AppTheme.accentGreen, width: 2))),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Name is required';
            }
            return null;
          }),
      SizedBox(height: 2.h),
      TextFormField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
              labelText: 'Phone Number',
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      BorderSide(color: AppTheme.accentGreen, width: 2))),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Phone number is required';
            }
            return null;
          }),
      SizedBox(height: 2.h),
      TextFormField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
              labelText: 'Email (Optional)',
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      BorderSide(color: AppTheme.accentGreen, width: 2)))),
      SizedBox(height: 2.h),
      TextFormField(
          controller: _addressController,
          maxLines: 3,
          decoration: InputDecoration(
              labelText: 'Service Address',
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      BorderSide(color: AppTheme.accentGreen, width: 2))),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Service address is required';
            }
            return null;
          }),
    ]);
  }

  Widget _buildDateTimeSection(ThemeData theme, bool isDark) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Booking Date & Time',
          style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? AppTheme.pureWhite : AppTheme.primaryBlack)),
      SizedBox(height: 2.h),
      Row(children: [
        Expanded(
            child: InkWell(
                onTap: _selectDate,
                child: Container(
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                        border: Border.all(
                            color: AppTheme.mediumGray.withValues(alpha: 0.3)),
                        borderRadius: BorderRadius.circular(12)),
                    child: Row(children: [
                      CustomIconWidget(
                          iconName: 'calendar_today',
                          color: AppTheme.accentGreen,
                          size: 20),
                      SizedBox(width: 3.w),
                      Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Date',
                                style: theme.textTheme.bodySmall
                                    ?.copyWith(color: AppTheme.mediumGray)),
                            Text(
                                '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                                style: theme.textTheme.bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.w600)),
                          ]),
                    ])))),
        SizedBox(width: 4.w),
        Expanded(
            child: InkWell(
                onTap: _selectTime,
                child: Container(
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                        border: Border.all(
                            color: AppTheme.mediumGray.withValues(alpha: 0.3)),
                        borderRadius: BorderRadius.circular(12)),
                    child: Row(children: [
                      CustomIconWidget(
                          iconName: 'access_time',
                          color: AppTheme.accentGreen,
                          size: 20),
                      SizedBox(width: 3.w),
                      Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Time',
                                style: theme.textTheme.bodySmall
                                    ?.copyWith(color: AppTheme.mediumGray)),
                            Text(_selectedTime.format(context),
                                style: theme.textTheme.bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.w600)),
                          ]),
                    ])))),
      ]),
    ]);
  }

  Widget _buildNotesSection(ThemeData theme, bool isDark) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Additional Notes (Optional)',
          style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? AppTheme.pureWhite : AppTheme.primaryBlack)),
      SizedBox(height: 2.h),
      TextFormField(
          controller: _notesController,
          maxLines: 3,
          decoration: InputDecoration(
              hintText: 'Any specific requirements or instructions...',
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      BorderSide(color: AppTheme.accentGreen, width: 2)))),
    ]);
  }

  Widget _buildBottomSection(ThemeData theme, bool isDark) {
    final totalAmount = _selectedPricing?.price ?? 0;

    return Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
            color: isDark ? AppTheme.primaryBlack : AppTheme.pureWhite,
            border: Border(
                top: BorderSide(
                    color: AppTheme.mediumGray.withValues(alpha: 0.2),
                    width: 1)),
            boxShadow: [
              BoxShadow(
                  color: AppTheme.primaryBlack.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, -2)),
            ]),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          // Total amount display
          Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                  color: AppTheme.accentGreen.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: AppTheme.accentGreen.withValues(alpha: 0.3))),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total Amount',
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600)),
                    Text('₹${totalAmount.toStringAsFixed(0)}',
                        style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppTheme.accentGreen)),
                  ])),
          SizedBox(height: 2.h),

          // Confirm booking button
          Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    AppTheme.accentGreen,
                    AppTheme.accentGreen.withValues(alpha: 0.8)
                  ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                        color: AppTheme.accentGreen.withValues(alpha: 0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 6)),
                  ]),
              child: ElevatedButton(
                  onPressed: _isLoading ? null : _confirmBooking,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      padding: EdgeInsets.symmetric(vertical: 2.h)),
                  child: _isLoading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                              color: AppTheme.primaryBlack, strokeWidth: 2))
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                              CustomIconWidget(
                                  iconName: 'check',
                                  color: AppTheme.primaryBlack,
                                  size: 20),
                              SizedBox(width: 3.w),
                              Text('Confirm Booking',
                                  style: theme.textTheme.titleMedium?.copyWith(
                                      color: AppTheme.primaryBlack,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.5)),
                            ]))),
        ]));
  }
}