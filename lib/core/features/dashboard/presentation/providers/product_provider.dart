import 'package:appsmarketplace/core/constants/api_constants.dart';
import 'package:appsmarketplace/core/services/dio_client.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../data/models/product_model.dart';

enum ProductStatus { initial, loading, loaded, error }

class ProductProvider extends ChangeNotifier {
  ProductStatus _status = ProductStatus.initial;
  List<ProductModel> _products = [];
  String? _error;

  // Getters
  ProductStatus get status => _status;
  List<ProductModel> get products => _products;
  String? get error => _error;
  bool get isLoading => _status == ProductStatus.loading;
  bool get isLoaded => _status == ProductStatus.loaded;
  bool get hasError => _status == ProductStatus.error;

  Future<void> fetchProducts() async {
    _status = ProductStatus.loading;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // simulasi loading

    _products = [
      ProductModel(
        id: 1,
        name: "Sepatu Ortus",
        price: 750000,
        category: "Running Recovery",
        imageUrl: "https://i.ibb.co.com/Xx8Bp703/MOHON-TANYAKAN-TERLEBIH-DAHULU-KETERSEDIAAN-STOK.jpg",
      ),
      
    ];

    _status = ProductStatus.loaded;
    notifyListeners();
  }

  // Method untuk refresh data
  Future<void> refreshProducts() async {
    await fetchProducts();
  }

  // Method untuk clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
