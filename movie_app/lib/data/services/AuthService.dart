import 'dart:convert';

import '../../core/services/ApiService.dart';
import '../../core/constanst/app_endpoints.dart';
import '../../core/storage/token_storage.dart';

class AuthService {
  AuthService._();
  static Future<bool> login(String email, String password) async {
    final response = await ApiClient.post(ApiEndpoints.login, {
      'email': email,
      'password': password,
    });

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      await TokenStorage.saveToken(data['token']);
      return true;
    }
    return false;
  }

  static Future<void> logout() async {
    await ApiClient.post(ApiEndpoints.logout, {});
    await TokenStorage.clearToken();
  }
}