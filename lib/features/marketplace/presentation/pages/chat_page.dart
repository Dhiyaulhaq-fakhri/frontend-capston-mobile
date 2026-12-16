
// ignore_for_file: unnecessary_underscores

import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:frontend_capston/core/api_config.dart';
import 'package:frontend_capston/services/auth_service.dart';

class ChatPage extends StatefulWidget {
  final int farmerId;
  final String storeName;
  final Map<String, dynamic> livestock;

  const ChatPage({
    super.key,
    required this.farmerId,
    required this.storeName,
    required this.livestock,
  });

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final Color primaryGreen = const Color(0xFF0F5D3B);
  final Color bgColor = const Color(0xFFF3F6FF);
  final Color bubbleSeller = const Color(0xFFE8EDFF);
  final Color bubbleBuyer = const Color(0xFF0F5D3B);

  final TextEditingController _chatController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  int? _conversationId;
  int? _currentUserId;

  List<Map<String, dynamic>> _messages = [];

  bool _isLoading = true;
  bool _isSending = false;
  String? _errorMessage;

  Timer? _refreshTimer;

  // =========================================================
  // INISIALISASI CHAT
  // =========================================================

  @override
  void initState() {
    super.initState();
    _initializeChat();
  }

  Future<Map<String, String>> _getHeaders() async {
    final token = await AuthService.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Token login tidak ditemukan. Silakan login kembali.');
    }

    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  int _getUserIdFromToken(String token) {
    final parts = token.split('.');

    if (parts.length != 3) {
      throw Exception('Format token tidak valid');
    }

    final payload = jsonDecode(
      utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
    );

    return int.parse(payload['sub'].toString());
  }

  Future<Map<String, dynamic>> _apiRequest(
    Future<http.Response> request,
  ) async {
    final response = await request;
    final decoded = jsonDecode(response.body);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final message = decoded is Map
          ? decoded['message']?.toString() ?? 'Permintaan gagal'
          : 'Permintaan gagal';

      throw Exception(message);
    }

    if (decoded is! Map || decoded['success'] != true) {
      throw Exception(
        decoded is Map
            ? decoded['message']?.toString() ?? 'Respons server tidak valid'
            : 'Respons server tidak valid',
      );
    }

    return Map<String, dynamic>.from(decoded);
  }

  Future<void> _initializeChat() async {
    try {
      final headers = await _getHeaders();
      final token = await AuthService.getToken();

      if (token == null) {
        throw Exception('Token login tidak ditemukan');
      }

      _currentUserId = _getUserIdFromToken(token);

      // Memulai percakapan atau mengambil percakapan yang sudah ada.
      final response = await _apiRequest(
        http.post(
          Uri.parse('${ApiConfig.baseUrl}/chats/start'),
          headers: headers,
          body: jsonEncode({
            'farmerId': widget.farmerId,
          }),
        ),
      );

      final conversation = Map<String, dynamic>.from(
        response['data'],
      );

      _conversationId = int.parse(
        conversation['id'].toString(),
      );

      await _loadMessages();

      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage = null;
      });

      _startAutoRefresh();
      _scrollToBottom();
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage = e.toString();
      });
    }
  }

  // =========================================================
  // MEMUAT PESAN
  // =========================================================

  Future<void> _loadMessages({bool showLoading = false}) async {
    if (_conversationId == null) return;

    try {
      if (showLoading && mounted) {
        setState(() {
          _isLoading = true;
        });
      }

      final headers = await _getHeaders();

      final response = await _apiRequest(
        http.get(
          Uri.parse(
            '${ApiConfig.baseUrl}/chats/$_conversationId/messages',
          ),
          headers: headers,
        ),
      );

      final data = response['data'] as List;

      if (!mounted) return;

      setState(() {
        _messages = data.map((item) {
          return Map<String, dynamic>.from(item);
        }).toList();

        _isLoading = false;
        _errorMessage = null;
      });
    } catch (e) {
      if (!mounted) return;

      if (showLoading) {
        setState(() {
          _isLoading = false;
          _errorMessage = e.toString();
        });
      }
    }
  }

  void _startAutoRefresh() {
    _refreshTimer?.cancel();

    _refreshTimer = Timer.periodic(
      const Duration(seconds: 3),
      (_) {
        if (_conversationId != null && mounted && !_isSending) {
          _loadMessages();
        }
      },
    );
  }

  // =========================================================
  // MENGIRIM PESAN
  // =========================================================

  Future<void> _sendMessage() async {
    final content = _chatController.text.trim();

    if (content.isEmpty ||
        _conversationId == null ||
        _isSending) {
      return;
    }

    setState(() {
      _isSending = true;
    });

    try {
      final headers = await _getHeaders();

      await _apiRequest(
        http.post(
          Uri.parse(
            '${ApiConfig.baseUrl}/chats/$_conversationId/messages',
          ),
          headers: headers,
          body: jsonEncode({
            'content': content,
          }),
        ),
      );

      if (!mounted) return;

      _chatController.clear();

      await _loadMessages();

      _scrollToBottom();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mengirim pesan: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSending = false;
        });
      }
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  // =========================================================
  // DATA PRODUK
  // =========================================================

  String get _productName {
    return widget.livestock['title']?.toString() ??
        widget.livestock['name']?.toString() ??
        'Produk ternak';
  }

  String get _productPrice {
    final price = widget.livestock['price'];

    if (price == null) return 'Harga belum tersedia';

    return 'Rp ${price.toString()}';
  }

  String? get _productImage {
    final images = widget.livestock['images'];

    if (images is! List || images.isEmpty) return null;

    final firstImage = images.first;

    if (firstImage is! Map) return null;

    final url = firstImage['url']?.toString();

    if (url == null || url.isEmpty) return null;

    if (url.startsWith('http')) return url;

    return '${ApiConfig.baseUrl}$url';
  }

  String _formatTime(dynamic value) {
    if (value == null) return '';

    final date = DateTime.tryParse(value.toString());

    if (date == null) return '';

    final local = date.toLocal();

    return '${local.hour.toString().padLeft(2, '0')}:'
        '${local.minute.toString().padLeft(2, '0')}';
  }

  bool _isMyMessage(Map<String, dynamic> message) {
    final senderId = message['senderId'] ??
        (message['sender'] is Map
            ? message['sender']['id']
            : null);

    return senderId != null &&
        _currentUserId != null &&
        senderId.toString() == _currentUserId.toString();
  }

  // =========================================================
  // DISPOSE
  // =========================================================

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _chatController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: primaryGreen.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.storefront,
                color: primaryGreen,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.storeName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const Row(
                    children: [
                      Icon(
                        Icons.circle,
                        color: Colors.green,
                        size: 7,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'Percakapan peternak',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.refresh,
              color: Colors.black87,
            ),
            onPressed: () => _loadMessages(showLoading: true),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _buildChatArea(),
          ),
          _buildInputArea(),
        ],
      ),
    );
  }

  // =========================================================
  // AREA CHAT
  // =========================================================

  Widget _buildChatArea() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off,
                size: 45,
                color: Colors.grey,
              ),
              const SizedBox(height: 12),
              const Text(
                'Tidak dapat membuka percakapan',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _initializeChat,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryGreen,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      children: [
        _buildSellerCard(),
        const SizedBox(height: 12),
        _buildProductCard(),
        const SizedBox(height: 12),
        _buildProtectionCard(),
        const SizedBox(height: 20),

        if (_messages.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 35),
            child: Column(
              children: [
                Icon(
                  Icons.chat_bubble_outline,
                  color: Colors.grey,
                  size: 42,
                ),
                SizedBox(height: 10),
                Text(
                  'Belum ada pesan',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Mulai percakapan dengan peternak.',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          )
        else
          ..._messages.map((message) {
            final isMine = _isMyMessage(message);
            final content = message['content']?.toString() ?? '';
            final time = _formatTime(message['createdAt']);

            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: isMine
                  ? _buildBubbleBuyer(content, time)
                  : _buildBubbleSeller(
                      content,
                      widget.storeName,
                      time,
                    ),
            );
          }),
      ],
    );
  }

  // =========================================================
  // KARTU PETERNak
  // =========================================================

  Widget _buildSellerCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: primaryGreen,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.store,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.storeName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                const Row(
                  children: [
                    Icon(
                      Icons.verified,
                      color: Colors.blue,
                      size: 13,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Peternak terdaftar',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(
            Icons.chat,
            color: primaryGreen,
            size: 20,
          ),
        ],
      ),
    );
  }

  // =========================================================
  // KARTU PRODUK
  // =========================================================

  Widget _buildProductCard() {
    final image = _productImage;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: image != null
                    ? Image.network(
                        image,
                        width: 75,
                        height: 75,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) {
                          return _imagePlaceholder();
                        },
                      )
                    : _imagePlaceholder(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'PRODUK YANG DITANYAKAN',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _productName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _productPrice,
                      style: TextStyle(
                        color: primaryGreen,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      width: 75,
      height: 75,
      color: Colors.grey.shade200,
      child: const Icon(
        Icons.pets,
        color: Colors.grey,
        size: 30,
      ),
    );
  }

  // =========================================================
  // JAMINAN TRANSAKSI
  // =========================================================

  Widget _buildProtectionCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.shield,
            color: primaryGreen,
            size: 20,
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Komunikasi dengan Peternak',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Pastikan detail hewan, harga, dan kesepakatan transaksi dikonfirmasi sebelum melakukan pembayaran.',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 10,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // BUBBLE PEMBELI
  // =========================================================

  Widget _buildBubbleBuyer(String text, String time) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.78,
          ),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: bubbleBuyer,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
              bottomLeft: Radius.circular(16),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                time,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 9,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // =========================================================
  // BUBBLE PETERNak
  // =========================================================

  Widget _buildBubbleSeller(
    String text,
    String? senderName,
    String time,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.78,
          ),
          padding: const EdgeInsets.all(12),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (senderName != null) ...[
                Text(
                  senderName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 5),
              ],
              Text(
                text,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                time,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 9,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // =========================================================
  // INPUT CHAT
  // =========================================================

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: bubbleSeller,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.add,
                color: primaryGreen,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: TextField(
                  controller: _chatController,
                  minLines: 1,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: 'Ketik pesan...',
                    hintStyle: TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                    border: InputBorder.none,
                  ),
                  onSubmitted: (_) => _sendMessage(),
                ),
              ),
            ),
            const SizedBox(width: 5),
            GestureDetector(
              onTap: _isSending ? null : _sendMessage,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _isSending
                      ? Colors.grey
                      : primaryGreen,
                  shape: BoxShape.circle,
                ),
                child: _isSending
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(
                        Icons.send,
                        color: Colors.white,
                        size: 20,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
