import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/api_service.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoggedIn = false;

  User? get user => _user;
  bool get isLoggedIn => _isLoggedIn;

  bool login(String username, String password) {
    if (username == 'mor_2314' && password == '83r5^_') {
      _user = User(
        id: 1,
        email: 'john@gmail.com',
        username: 'johnd',
        name: Name(firstname: 'John', lastname: 'Doe'),
        phone: '1-570-236-7033',
      );
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    _user = null;
    notifyListeners();
  }
}

class ProductProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  Future<void> fetchInitialData() async {
    _isLoading = true;
    notifyListeners();
    _products = await _apiService.getProducts();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> refreshProducts() async {
    _products = await _apiService.getProducts();
    notifyListeners();
  }

  // ক্যাটাগরি অনুযায়ী ডাটা ফিল্টার করার সঠিক মেথড
  List<Product> getFilteredProducts(String category) {
    if (category == 'All') return _products;

    // FakeStore API category string mapping
    String filterKey = category.toLowerCase();
    if (category == "Men's") filterKey = "men's clothing";
    if (category == "Women's") filterKey = "women's clothing";

    return _products.where((p) => p.category.toLowerCase() == filterKey).toList();
  }
}