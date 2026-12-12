
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:frontend_capston/core/api_config.dart';
import 'package:frontend_capston/services/auth_service.dart';

class SavingsService {
  static Future<Map<String, String>> _headers() async {
    final token = await AuthService.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Sesi login tidak ditemukan. Silakan login kembali.');
    }

    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  static dynamic _handleResponse(http.Response response) {
    final body = jsonDecode(response.body);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final message = body is Map ? body['message'] : null;

      if (message is List) {
        throw Exception(message.join('\n'));
      }

      throw Exception(
        message?.toString() ?? 'Terjadi kesalahan pada server.',
      );
    }

    if (body is Map && body.containsKey('data')) {
      return body['data'];
    }

    return body;
  }

  // Mengambil tabungan terbaru milik akun yang sedang login.
  static Future<Map<String, dynamic>?> getMySaving() async {
    final response = await http.get(
      Uri.parse('${ApiConfig.baseUrl}/savings/me'),
      headers: await _headers(),
    );

    final data = _handleResponse(response);

    if (data == null) return null;

    return Map<String, dynamic>.from(data as Map);
  }

  // Membuat target tabungan.
  static Future<void> createSaving({
    required double targetAmount,
    required String targetDate,
  }) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/savings'),
      headers: await _headers(),
      body: jsonEncode({
        'targetAmount': targetAmount,
        'targetDate': targetDate,
      }),
    );

    _handleResponse(response);
  }

  // Mengubah target tabungan.
  static Future<void> updateSaving({
    required int savingId,
    required double targetAmount,
    required String targetDate,
  }) async {
    final response = await http.patch(
      Uri.parse('${ApiConfig.baseUrl}/savings/$savingId'),
      headers: await _headers(),
      body: jsonEncode({
        'targetAmount': targetAmount,
        'targetDate': targetDate,
      }),
    );

    _handleResponse(response);
  }

  // Menyimpan setoran atau penarikan.
  static Future<void> addTransaction({
    required int savingId,
    required String type,
    required double amount,
    String? note,
  }) async {
    final response = await http.post(
      Uri.parse(
        '${ApiConfig.baseUrl}/savings/$savingId/transactions',
      ),
      headers: await _headers(),
      body: jsonEncode({
        'type': type,
        'amount': amount,
        if (note != null && note.isNotEmpty) 'note': note,
      }),
    );

    _handleResponse(response);
  }

  // Menyelesaikan target tabungan.
  static Future<void> completeSaving({
    required int savingId,
  }) async {
    final response = await http.patch(
      Uri.parse(
        '${ApiConfig.baseUrl}/savings/$savingId/complete',
      ),
      headers: await _headers(),
    );

    _handleResponse(response);
  }
}
