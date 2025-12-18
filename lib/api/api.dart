import 'package:dio/dio.dart';
import 'package:flutter_lamlai/model/product.dart';

class ProductAPI {
  final Dio dio = Dio();

  Future<List<Product>> getAllProducts() async {
    final response = await dio.get('https://fakestoreapi.com/products');

    List<Product> ls = [];

    if (response.statusCode == 200) {
      List data = response.data;
      ls = data.map((x) => Product.fromJson(x)).toList();
    } else {
      print("Lỗi khi tải API");
    }

    return ls;
  }
}

final productAPI = ProductAPI();
