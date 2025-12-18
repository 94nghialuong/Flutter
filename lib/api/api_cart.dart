import 'package:dio/dio.dart';
import 'package:flutter_lamlai/model/cart.dart';

class CartAPI {
  final Dio dio = Dio();

  /// Lấy toàn bộ carts
  Future<List<Cart>> getAllCarts() async {
    try {
      final response = await dio.get("https://fakestoreapi.com/carts");

      List<Cart> carts = (response.data as List)
          .map((e) => Cart.fromJson(e))
          .toList();

      return carts;
    } catch (e) {
      print("Lỗi getAllCarts: $e");
      return [];
    }
  }

  /// Lấy cart theo ID
  Future<Cart?> getCartById(int id) async {
    try {
      final response = await dio.get("https://fakestoreapi.com/carts/$id");

      return Cart.fromJson(response.data);
    } catch (e) {
      print("Lỗi getCartById: $e");
      return null;
    }
  }

  /// Lấy cart theo userId
  Future<List<Cart>> getCartsByUser(int userId) async {
    try {
      final response = await dio.get(
        "https://fakestoreapi.com/carts/user/$userId",
      );

      return (response.data as List).map((e) => Cart.fromJson(e)).toList();
    } catch (e) {
      print("Lỗi getCartsByUser: $e");
      return [];
    }
  }

  /// Thêm cart mới (POST)
  Future<Cart?> addCart(Cart cart) async {
    try {
      final response = await dio.post(
        "https://fakestoreapi.com/carts",
        data: cart.toJson(),
      );

      return Cart.fromJson(response.data);
    } catch (e) {
      print("Lỗi addCart: $e");
      return null;
    }
  }

  /// Cập nhật cart (PUT)
  Future<Cart?> updateCart(int id, Cart cart) async {
    try {
      final response = await dio.put(
        "https://fakestoreapi.com/carts/$id",
        data: cart.toJson(),
      );

      return Cart.fromJson(response.data);
    } catch (e) {
      print("Lỗi updateCart: $e");
      return null;
    }
  }

  /// Xóa cart (DELETE)
  Future<bool> deleteCart(int id) async {
    try {
      await dio.delete("https://fakestoreapi.com/carts/$id");
      return true;
    } catch (e) {
      print("Lỗi deleteCart: $e");
      return false;
    }
  }
}

var cartApi = CartAPI();
