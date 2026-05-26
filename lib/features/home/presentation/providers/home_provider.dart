import 'package:flutter/material.dart';
import '../../data/models/home_mock_data.dart';

class HomeProvider extends ChangeNotifier {
  bool _isLoading = true;
  String _selectedCategory = "Domestic";
  int _activeBannerIndex = 0;

  bool get isLoading => _isLoading;
  String get selectedCategory => _selectedCategory;
  int get activeBannerIndex => _activeBannerIndex;

  List<CylinderProduct> get filteredProducts {
    if (_selectedCategory == "Domestic") {
      return HomeMockData.products.where((p) => p.category == "Domestic" || p.category == "Premium").toList();
    }
    return HomeMockData.products.where((p) => p.category == _selectedCategory).toList();
  }

  HomeProvider() {
    loadHomeData();
  }

  Future<void> loadHomeData() async {
    // Simulate network delay for Shimmer loaders (default is already _isLoading = true)
    await Future.delayed(const Duration(seconds: 1));
    _isLoading = false;
    notifyListeners();
  }

  void setSelectedCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void setActiveBanner(int index) {
    _activeBannerIndex = index;
    notifyListeners();
  }
}
