import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/models.dart';

class ApiService {
  static const String baseUrl = 'https://fakestoreapi.com';

  // Get all products
  Future<List<Product>> getProducts() async {
    try {
      print('📦 Fetching products from API...');
      final response = await http.get(
        Uri.parse('$baseUrl/products'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      print('📊 Products response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        print('✅ Products received: ${data.length}');
        return data.map((item) => Product.fromJson(item)).toList();
      } else {
        print('❌ Failed to load products: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
      return [];
    } catch (e) {
      print('🔥 Error getting products: $e');
      return [];
    }
  }

  // Get all categories
  Future<List<String>> getCategories() async {
    try {
      print('📁 Fetching categories from API...');
      final response = await http.get(
        Uri.parse('$baseUrl/products/categories'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      print('📊 Categories response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        List<String> categories = List<String>.from(data);
        print('✅ Categories received: $categories');
        return categories;
      } else {
        print('❌ Failed to load categories: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
      return [];
    } catch (e) {
      print('🔥 Error getting categories: $e');
      return [];
    }
  }

  // Get single product by id
  Future<Product?> getProduct(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products/$id'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return Product.fromJson(json.decode(response.body));
      }
      return null;
    } catch (e) {
      print('Error getting product: $e');
      return null;
    }
  }

  // Get products by category
  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products/category/$category'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((item) => Product.fromJson(item)).toList();
      }
      return [];
    } catch (e) {
      print('Error getting products by category: $e');
      return [];
    }
  }

  // Get all users
  Future<List<User>> getUsers() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((item) => User.fromJson(item)).toList();
      }
      return [];
    } catch (e) {
      print('Error getting users: $e');
      return [];
    }
  }

  // Get single user by id
  Future<User?> getUser(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users/$id'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return User.fromJson(json.decode(response.body));
      }
      return null;
    } catch (e) {
      print('Error getting user: $e');
      return null;
    }
  }
}