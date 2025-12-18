import 'package:flutter/material.dart';
import 'package:flutter_lamlai/api/api.dart';
import 'package:flutter_lamlai/model/product.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> products = [];
  bool isLoading = false;

  Future<void> fetchProducts() async {
    isLoading = true;
    notifyListeners();

    products = await productAPI.getAllProducts();

    isLoading = false;
    notifyListeners();
  }

  loadProducts() {}
}
