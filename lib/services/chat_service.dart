
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:frontend_capston/core/api_config.dart';
import 'package:frontend_capston/services/auth_service.dart';

class ChatService {
  static Future<Map<String, String>> _headers() async {
    final token = await AuthService.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Token login tidak ditemukan. Silakan login kembali.');
    }

    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  static Future<Map<String, dynamic>> _request(
    Future<http.Response> request,
  ) async {
    final response = await request;
    final body = jsonDecode(response.body);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(
        body is Map ? body['message'] ?? 'Permintaan chat gagal' : 'Permintaan chat gagal',
      );
    }

    return Map<String, dynamic>.from(body);
  }

  // Memulai atau mengambil percakapan yang sudah ada.
  static Future<int> startChat(int farmerId) async {
    final headers = await _headers();

    final response = await _request(
      http.post(
        Uri.parse('${ApiConfig.baseUrl}/chats/start'),
        headers: headers,
        body: jsonEncode({'farmerId': farmerId}),
      ),
    );

    final data = Map<String, dynamic>.from(response['data']);
    return int.parse(data['id'].toString());
  }

  // Mengambil riwayat pesan.
  static Future<List<Map<String, dynamic>>> getMessages(
    int conversationId,
  ) async {
    final headers = await _headers();

    final response = await _request(
      http.get(
        Uri.parse(
          '${ApiConfig.baseUrl}/chats/$conversationId/messages',
        ),
        headers: headers,
      ),
    );

    return List<Map<String, dynamic>>.from(
      (response['data'] as List).map(
        (item) => Map<String, dynamic>.from(item),
      ),
    );
  }

  // Mengirim pesan.
  static Future<Map<String, dynamic>> sendMessage(
    int conversationId,
    String content,
  ) async {
    final headers = await _headers();

    final response = await _request(
      http.post(
        Uri.parse(
          '${ApiConfig.baseUrl}/chats/$conversationId/messages',
        ),
        headers: headers,
        body: jsonEncode({'content': content}),
      ),
    );

    return Map<String, dynamic>.from(response['data']);
  }
}
