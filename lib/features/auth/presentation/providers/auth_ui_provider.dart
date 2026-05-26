import 'package:flutter/material.dart';

class AuthUiProvider extends ChangeNotifier {
  String _selectedCountryCode = '+971';
  String _phoneNumber = '';
  bool _isLoading = false;

  String get selectedCountryCode => _selectedCountryCode;
  String get phoneNumber => _phoneNumber;
  bool get isLoading => _isLoading;

  void setCountryCode(String code) {
    _selectedCountryCode = code;
    notifyListeners();
  }

  void setPhoneNumber(String number) {
    _phoneNumber = number;
    notifyListeners();
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
