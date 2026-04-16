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
    _error = null;
    notifyListeners();

    try {
      final response = await DioClient.instance.get(ApiConstants.products);

      final List<dynamic> data = response.data;

      _products = data.map((e) => ProductModel.fromJson(e)).toList();

      _status = ProductStatus.loaded;
    } on DioException catch (e) {
      _error = e.response?.data['message'] ?? 'Gagal memuat produk';
      _status = ProductStatus.error;
    }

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
