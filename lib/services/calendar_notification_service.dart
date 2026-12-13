import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:frontend_capston/core/api_config.dart';
import 'package:frontend_capston/services/auth_service.dart';

/// Client API untuk kalender ibadah dan notifikasi pengguna.
class CalendarNotificationService {
  static Future<Map<String, String>> _headers({bool requireAuth = true}) async {
    final token = await AuthService.getToken();
    if (requireAuth && (token == null || token.isEmpty)) {
      throw Exception('Sesi login tidak ditemukan. Silakan login kembali.');
    }

    return {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  static Map<String, dynamic> _decodeResponse(http.Response response) {
    final dynamic decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw Exception('Format respons backend tidak valid.');
    }

    if (response.statusCode < 200 || response.statusCode >= 300 ||
        decoded['success'] == false) {
      final message = decoded['message'];
      throw Exception(message is List ? message.join('\n') :
          (message?.toString() ?? 'Permintaan ke server gagal.'));
    }
    return decoded;
  }

  static Future<List<Map<String, dynamic>>> getIslamicEvents(int year) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/islamic-events')
        .replace(queryParameters: {'year': year.toString()});
    final response = await http.get(uri, headers: await _headers(requireAuth: false));
    final body = _decodeResponse(response);
    final data = body['data'];
    if (data is! List) return [];
    return data.whereType<Map>().map((item) => Map<String, dynamic>.from(item)).toList();
  }

  static Future<Map<String, dynamic>> createReminder({
    required String title,
    required String message,
    required DateTime scheduledAt,
    required String referenceDate,
  }) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/notifications/reminders'),
      headers: await _headers(),
      body: jsonEncode({
        'title': title,
        'message': message,
        // Kirim UTC agar waktu lokal pengguna tidak bergeser saat dibaca PostgreSQL.
        'scheduledAt': scheduledAt.toUtc().toIso8601String(),
        'referenceDate': referenceDate,
      }),
    );
    return _decodeResponse(response);
  }

  static Future<List<Map<String, dynamic>>> getNotifications() async {
    final response = await http.get(
      Uri.parse('${ApiConfig.baseUrl}/notifications'),
      headers: await _headers(),
    );
    final body = _decodeResponse(response);
    final data = body['data'];
    if (data is! List) return [];
    return data.whereType<Map>().map((item) => Map<String, dynamic>.from(item)).toList();
  }

  static Future<void> markAsRead(String id) async {
    await _requestById('PATCH', '/notifications/$id/read');
  }

  static Future<void> markAllAsRead() async {
    final response = await http.patch(
      Uri.parse('${ApiConfig.baseUrl}/notifications/read-all'),
      headers: await _headers(),
    );
    _decodeResponse(response);
  }

  static Future<void> deleteNotification(String id) async {
    await _requestById('DELETE', '/notifications/$id');
  }

  static Future<void> deleteAllNotifications() async {
    final response = await http.delete(
      Uri.parse('${ApiConfig.baseUrl}/notifications'),
      headers: await _headers(),
    );
    _decodeResponse(response);
  }

  static Future<void> _requestById(String method, String path) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}$path');
    final headers = await _headers();
    final http.Response response;
    if (method == 'PATCH') {
      response = await http.patch(uri, headers: headers);
    } else {
      response = await http.delete(uri, headers: headers);
    }
    _decodeResponse(response);
  }
}
