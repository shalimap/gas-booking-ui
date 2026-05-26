import 'package:flutter/material.dart';

class AddressModel {
  final String id;
  final String label;
  final String fullAddress;
  final bool isDefault;
  final IconData icon;

  const AddressModel({
    required this.id,
    required this.label,
    required this.fullAddress,
    required this.isDefault,
    required this.icon,
  });
}

class PaymentCardModel {
  final String id;
  final String brand;
  final String lastFour;
  final String expiryDate;
  final bool isDefault;

  const PaymentCardModel({
    required this.id,
    required this.brand,
    required this.lastFour,
    required this.expiryDate,
    required this.isDefault,
  });
}
