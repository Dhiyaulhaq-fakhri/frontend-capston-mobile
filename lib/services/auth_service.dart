
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../core/api_config.dart';

class AuthService {
  // Menyimpan token dan informasi pengguna setelah autentikasi.
  static Future<void> _saveAuthData(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      'access_token',
      data['accessToken'].toString(),
    );

    if (data['user'] != null) {
      await prefs.setString(
        'user_data',
        jsonEncode(data['user']),
      );
    }
  }

  // Login menggunakan email dan password.
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.loginUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      final responseBody = jsonDecode(response.body);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = responseBody['data'];

        if (data == null || data['accessToken'] == null) {
          throw Exception('Token login tidak ditemukan dari backend.');
        }

        await _saveAuthData(Map<String, dynamic>.from(data));

        return {
          'success': true,
          'message': responseBody['message'] ?? 'Login berhasil',
          'data': data,
        };
      }

      throw Exception(_getErrorMessage(responseBody));
    } catch (e) {
      throw Exception(
        e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  // Register menggunakan data dari halaman pendaftaran.
  static Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    String? phone,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.registerUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'name': name.trim(),
          'email': email.trim(),
          'password': password,
          'confirmPassword': confirmPassword,
          if (phone != null && phone.trim().isNotEmpty)
            'phone': phone.trim(),
        }),
      );

      final responseBody = jsonDecode(response.body);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = responseBody['data'];

        if (data == null || data['accessToken'] == null) {
          throw Exception(
            'Token registrasi tidak ditemukan dari backend.',
          );
        }

        await _saveAuthData(Map<String, dynamic>.from(data));

        return {
          'success': true,
          'message': responseBody['message'] ?? 'Registrasi berhasil',
          'data': data,
        };
      }

      throw Exception(_getErrorMessage(responseBody));
    } catch (e) {
      throw Exception(
        e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  // Mengambil pesan error dari respons backend.
  static String _getErrorMessage(Map<String, dynamic> responseBody) {
    final message = responseBody['message'];

    if (message is List) {
      return message.join('\n');
    }

    if (message != null) {
      return message.toString();
    }

    return 'Terjadi kesalahan. Silakan coba lagi.';
  }

  // Mengambil token yang tersimpan.
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }

  // Mengambil data pengguna.
  static Future<Map<String, dynamic>?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userData = prefs.getString('user_data');

    if (userData == null) return null;

    return jsonDecode(userData) as Map<String, dynamic>;
  }

  // Logout.
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('access_token');
    await prefs.remove('user_data');
  }
}
