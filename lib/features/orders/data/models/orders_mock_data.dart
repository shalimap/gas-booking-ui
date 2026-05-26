import 'package:flutter/material.dart';

// ── Status enum ───────────────────────────────────────────────────────────────

enum OrderStatus { confirmed, packed, outForDelivery, delivered, cancelled }

extension OrderStatusX on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.packed:
        return 'Packed';
      case OrderStatus.outForDelivery:
        return 'Out for Delivery';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  Color get color {
    switch (this) {
      case OrderStatus.confirmed:
        return const Color(0xFF4361EE);
      case OrderStatus.packed:
        return const Color(0xFFC9A84C);
      case OrderStatus.outForDelivery:
        return const Color(0xFF2A9D8F);
      case OrderStatus.delivered:
        return const Color(0xFF2A9D8F);
      case OrderStatus.cancelled:
        return const Color(0xFFE63946);
    }
  }

  bool get isActive =>
      this != OrderStatus.delivered && this != OrderStatus.cancelled;

  int get stepIndex {
    switch (this) {
      case OrderStatus.confirmed:
        return 0;
      case OrderStatus.packed:
        return 1;
      case OrderStatus.outForDelivery:
        return 2;
      case OrderStatus.delivered:
        return 3;
      case OrderStatus.cancelled:
        return 0;
    }
  }

  double get progress {
    switch (this) {
      case OrderStatus.confirmed:
        return 0.18;
      case OrderStatus.packed:
        return 0.45;
      case OrderStatus.outForDelivery:
        return 0.72;
      case OrderStatus.delivered:
        return 1.0;
      case OrderStatus.cancelled:
        return 0.0;
    }
  }
}

// ── Model ─────────────────────────────────────────────────────────────────────

class OrderModel {
  final String id;
  final String cylinderType;
  final String cylinderWeight;
  final double price;
  final String address;
  final String city;
  final String date;
  final String time;
  final OrderStatus status;
  final String? eta;
  final String? riderName;
  final String? riderRating;
  final String? riderPhone;
  final String paymentMethod;
  final double deliveryFee;

  const OrderModel({
    required this.id,
    required this.cylinderType,
    required this.cylinderWeight,
    required this.price,
    required this.address,
    required this.city,
    required this.date,
    required this.time,
    required this.status,
    this.eta,
    this.riderName,
    this.riderRating,
    this.riderPhone,
    required this.paymentMethod,
    this.deliveryFee = 10.0,
  });

  bool get isActive => status.isActive;
  double get total => price + deliveryFee;
}

// ── UAE mock data ─────────────────────────────────────────────────────────────

class OrdersMockData {
  OrdersMockData._();

  static const List<OrderModel> allOrders = [
    // ── Active orders ─────────────────────────────────────────────────────────
    OrderModel(
      id: 'UAE-48291',
      cylinderType: 'Domestic Gas',
      cylinderWeight: '11 kg',
      price: 75.0,
      address: 'Dubai Marina, Tower 4, Apt 802',
      city: 'Dubai',
      date: '18 May 2026',
      time: '10:32 AM',
      status: OrderStatus.outForDelivery,
      eta: '12 mins',
      riderName: 'Ahmed Al-Mansoori',
      riderRating: '4.8',
      riderPhone: '+971 50 123 4567',
      paymentMethod: 'Credit Card •• 4291',
      deliveryFee: 10.0,
    ),
    OrderModel(
      id: 'UAE-48105',
      cylinderType: 'Premium Composite',
      cylinderWeight: '22 kg',
      price: 130.0,
      address: 'Al Reem Island, Block B, Villa 12',
      city: 'Abu Dhabi',
      date: '18 May 2026',
      time: '09:15 AM',
      status: OrderStatus.packed,
      eta: '35 mins',
      paymentMethod: 'Apple Pay',
      deliveryFee: 15.0,
    ),

    // ── Past orders ───────────────────────────────────────────────────────────
    OrderModel(
      id: 'UAE-39102',
      cylinderType: 'Domestic Gas',
      cylinderWeight: '11 kg',
      price: 75.0,
      address: 'Dubai Marina, Tower 4, Apt 802',
      city: 'Dubai',
      date: '14 May 2026',
      time: '02:18 PM',
      status: OrderStatus.delivered,
      riderName: 'Khalid Al-Harthi',
      riderRating: '4.9',
      riderPhone: '+971 55 987 6543',
      paymentMethod: 'Credit Card •• 4291',
      deliveryFee: 10.0,
    ),
    OrderModel(
      id: 'UAE-37291',
      cylinderType: 'Premium Composite',
      cylinderWeight: '22 kg',
      price: 130.0,
      address: 'Sharjah Al Majaz, Block 3',
      city: 'Sharjah',
      date: '28 Apr 2026',
      time: '11:45 AM',
      status: OrderStatus.delivered,
      riderName: 'Omar Al-Zaabi',
      riderRating: '4.7',
      riderPhone: '+971 52 456 7890',
      paymentMethod: 'Cash on Delivery',
      deliveryFee: 12.0,
    ),
    OrderModel(
      id: 'UAE-35501',
      cylinderType: 'Mini Portable',
      cylinderWeight: '5 kg',
      price: 45.0,
      address: 'JBR Walk, Apt 305',
      city: 'Dubai',
      date: '10 Apr 2026',
      time: '04:30 PM',
      status: OrderStatus.delivered,
      riderName: 'Faisal Al-Rashidi',
      riderRating: '5.0',
      riderPhone: '+971 50 321 0987',
      paymentMethod: 'Apple Pay',
      deliveryFee: 8.0,
    ),
    OrderModel(
      id: 'UAE-33841',
      cylinderType: 'Commercial Heavy',
      cylinderWeight: '45 kg',
      price: 240.0,
      address: 'Deira City Centre, Shop 14',
      city: 'Dubai',
      date: '22 Mar 2026',
      time: '08:00 AM',
      status: OrderStatus.delivered,
      riderName: 'Mohammed Al-Nuaimi',
      riderRating: '4.6',
      riderPhone: '+971 56 789 0123',
      paymentMethod: 'Bank Transfer',
      deliveryFee: 25.0,
    ),
    OrderModel(
      id: 'UAE-31002',
      cylinderType: 'Domestic Gas',
      cylinderWeight: '11 kg',
      price: 75.0,
      address: 'Abu Dhabi Corniche, Villa 7',
      city: 'Abu Dhabi',
      date: '5 Mar 2026',
      time: '01:20 PM',
      status: OrderStatus.cancelled,
      paymentMethod: 'Credit Card •• 4291',
      deliveryFee: 10.0,
    ),
  ];
}
