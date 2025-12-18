import 'package:flutter/foundation.dart';
import 'package:flutter_lamlai/api/login_api.dart';

import 'package:flutter_lamlai/model/user.dart';

class AuthProvider extends ChangeNotifier {
  final AuthAPI _api = AuthAPI();

  bool loading = false;

  UserModel? _user;
  UserModel? get user => _user; // ✔ Getter để ProfileScreen dùng

  /// LOGIN
  Future<bool> login(String username, String password) async {
    loading = true;
    notifyListeners();

    final res = await _api.login(username, password);

    loading = false;

    // Nếu API trả lỗi {"message": "..."} hoặc null
    if (res == null || res["message"] != null || res["error"] != null) {
      notifyListeners();
      return false;
    }

    try {
      _user = UserModel.fromJson(res); // ✔ Lưu thông tin user
      notifyListeners();
      return true;
    } catch (e) {
      print("CONVERT MODEL ERROR: $e");
      notifyListeners();
      return false;
    }
  }

  /// LOGOUT
  void logout() {
    _user = null;
    notifyListeners();
  }
}
