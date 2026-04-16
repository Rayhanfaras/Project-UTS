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
        name: "Jersey Germany World Cup Home",
        price: 750000,
        category: "Player Version",
        imageUrl: "https://i.ibb.co/6JnYJxvk/Camiseta-Alemania-2026.jpg",
      ),
      ProductModel(
        id: 2,
        name: "Jersey Spain World Cup Away",
        price: 12000000,
        category: "Player Version",
        imageUrl: "https://i.ibb.co/p6hhRdXN/lamine-yamal-spain-s-2026-world-cup-kit.jpg",
      ),
      ProductModel(
        id: 3,
        name: "Jersey Brazil World Cup Home",
        price: 120000,
        category: "Player Version",
        imageUrl: "https://i.ibb.co/5DcX0Lv/Brazil-national-football-team-s-2026-FIFA-World-Cup-home-kit-designed-by-Nike.jpg",
      ),
      ProductModel(
        id: 4,
        name: "Jersey Argentina World Cup Away",
        price: 120000,
        category: "Player Version",
        imageUrl: "https://i.ibb.co/5DcX0Lv/Brazil-national-football-team-s-2026-FIFA-World-Cup-home-kit-designed-by-Nike.jpg",
      ),
      ProductModel(
        id: 5,
        name: "Jersey Portugal World Cup Home",
        price: 120000,
        category: "Player Version",
        imageUrl: "https://i.ibb.co/Tx8tv327/download-3.jpg",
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
