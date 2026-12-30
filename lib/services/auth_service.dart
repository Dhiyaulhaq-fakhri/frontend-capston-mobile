
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../core/api_config.dart';

class AuthService {
  // ==========================================
  // MENYIMPAN DATA AUTENTIKASI
  // ==========================================

  static Future<void> _saveAuthData(
    Map<String, dynamic> data,
  ) async {
    final accessToken = data['accessToken'];
    final user = data['user'];

    if (accessToken == null || accessToken.toString().isEmpty) {
      throw Exception('Token autentikasi tidak ditemukan.');
    }

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      'access_token',
      accessToken.toString(),
    );

    if (user != null) {
      await prefs.setString(
        'user_data',
        jsonEncode(user),
      );
    }
  }

  // ==========================================
  // MEMBACA RESPONSE BACKEND
  // ==========================================

  static Map<String, dynamic> _parseResponse(
    http.Response response,
  ) {
    try {
      final decoded = jsonDecode(response.body);

      if (decoded is Map<String, dynamic>) {
        return decoded;
      }

      throw Exception('Format respons backend tidak sesuai.');
    } on FormatException {
      throw Exception(
        'Respons backend bukan JSON yang valid. '
        'Periksa koneksi dan server backend.',
      );
    }
  }

  static String _getErrorMessage(
    Map<String, dynamic> responseBody,
  ) {
    final message = responseBody['message'];

    if (message is List) {
      return message.join('\n');
    }

    if (message != null) {
      return message.toString();
    }

    return 'Terjadi kesalahan. Silakan coba lagi.';
  }

  // ==========================================
  // LOGIN EMAIL DAN PASSWORD
  // ==========================================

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
          'email': email.trim(),
          'password': password,
        }),
      );

      final responseBody = _parseResponse(response);

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        final data = responseBody['data'];

        if (data is! Map<String, dynamic>) {
          throw Exception(
            'Data login tidak ditemukan dari backend.',
          );
        }

        await _saveAuthData(data);

        return {
          'success': true,
          'message':
              responseBody['message'] ?? 'Login berhasil',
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

  // ==========================================
  // LOGIN GOOGLE
  // ==========================================

  static Future<Map<String, dynamic>> loginWithGoogle({
    required String idToken,
  }) async {
    try {
      if (idToken.trim().isEmpty) {
        throw Exception('Google ID Token kosong.');
      }

      final response = await http.post(
        Uri.parse(ApiConfig.googleLoginUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'idToken': idToken,
        }),
      );

      final responseBody = _parseResponse(response);

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        final data = responseBody['data'];

        if (data is! Map<String, dynamic>) {
          throw Exception(
            'Data login Google tidak ditemukan.',
          );
        }

        if (data['accessToken'] == null ||
            data['user'] == null) {
          throw Exception(
            'Token atau data pengguna Google tidak lengkap.',
          );
        }

        await _saveAuthData(data);

        return {
          'success': true,
          'message':
              responseBody['message'] ??
              'Login Google berhasil',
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

  // ==========================================
  // REGISTER
  // ==========================================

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

      final responseBody = _parseResponse(response);

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        final data = responseBody['data'];

        if (data is! Map<String, dynamic>) {
          throw Exception(
            'Data registrasi tidak ditemukan dari backend.',
          );
        }

        await _saveAuthData(data);

        return {
          'success': true,
          'message':
              responseBody['message'] ??
              'Registrasi berhasil',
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

  // ==========================================
  // MENGAMBIL TOKEN
  // ==========================================

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString('access_token');
  }

  // ==========================================
  // MENGAMBIL DATA PENGGUNA
  // ==========================================

  static Future<Map<String, dynamic>?> getUser() async {
    final prefs = await SharedPreferences.getInstance();

    final userData = prefs.getString('user_data');

    if (userData == null || userData.isEmpty) {
      return null;
    }

    try {
      final decoded = jsonDecode(userData);

      if (decoded is Map<String, dynamic>) {
        return decoded;
      }

      return null;
    } catch (_) {
      return null;
    }
  }

  // ==========================================
  // LOGOUT
  // ==========================================

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('access_token');
    await prefs.remove('user_data');
  }
}
