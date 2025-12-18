import 'package:flutter/material.dart';
import 'package:flutter_lamlai/api/api_cart.dart';
import 'package:flutter_lamlai/model/cart.dart';

class CartProvider extends ChangeNotifier {
  List<Cart> carts = [];
  bool isLoading = false;

  Future<void> loadCarts() async {
    isLoading = true;
    notifyListeners();

    carts = await cartApi.getAllCarts();

    isLoading = false;
    notifyListeners();
  }

  Future<void> addCart(Cart cart) async {
    await cartApi.addCart(cart);
    await loadCarts();
  }

  Future<void> updateCart(int id, Cart cart) async {
    await cartApi.updateCart(id, cart);
    await loadCarts();
  }

  Future<void> deleteCart(int id) async {
    await cartApi.deleteCart(id);
    carts.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}
