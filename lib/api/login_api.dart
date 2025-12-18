import 'dart:convert';
import 'package:dio/dio.dart';

class AuthAPI {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://dummyjson.com",
      headers: {"Content-Type": "application/json"},
    ),
  );

  /// LOGIN API
  Future<dynamic> login(String username, String password) async {
    try {
      final response = await dio.post(
        "/auth/login",
        data: {"username": username, "password": password, "expiresInMins": 30},
      );

      if (response.statusCode == 200) {
        print("LOGIN SUCCESS:");
        print(jsonEncode(response.data));
        return response.data;
      }
    } on DioException catch (e) {
      print("LOGIN ERROR:");

      if (e.response != null) {
        print(e.response?.data);
        return e.response?.data;
      } else {
        print(e.message);
        return {"error": e.message};
      }
    }
  }
}
