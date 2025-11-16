import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_service.dart';

class AuthService {
  static Future<Map<String, dynamic>?> requestOTP(String phone) async {
    final response = await ApiService.post('/auth/request_otp', {'phone': phone});
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return null;
  }

  static Future<Map<String, dynamic>?> verifyOTP(String phone, String code) async {
    final response = await ApiService.post('/auth/verify_otp', {
      'phone': phone,
      'code': code,
    });
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['token'] != null) {
        await ApiService.setToken(data['token']);
      }
      return data;
    }
    return null;
  }

  static Future<void> logout() async {
    await ApiService.clearToken();
  }
}
