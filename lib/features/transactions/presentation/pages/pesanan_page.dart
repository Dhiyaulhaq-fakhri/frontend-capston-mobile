import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import 'package:frontend_capston/services/auth_service.dart';
import 'package:frontend_capston/core/auth_guard.dart';
import 'package:frontend_capston/core/api_config.dart';

enum OrderStatus {
  pending,
  paid,
  processing,
  shipped,
  completed,
  cancelled,
  expired,
}

enum OrderFilter { semua, berlangsung, selesai, dibatalkan }

class OrderItemData {
  final int id;
  final int livestockId;
  final int? shareId;
  final String name;
  final String type;
  final String breed;
  final String weight;
  final String? imageUrl;
  final int quantity;
  final int price;
  final int subtotal;

  const OrderItemData({
    required this.id,
    required this.livestockId,
    required this.name,
    required this.type,
    required this.breed,
    required this.weight,
    required this.quantity,
    required this.price,
    required this.subtotal,
    this.shareId,
    this.imageUrl,
  });

  factory OrderItemData.fromJson(Map<String, dynamic> json) {
    final livestock = _asMap(json['livestock']);
    final share = _asMap(json['share']);

    final isShare = json['shareId'] != null;

    final name = _string(
      livestock['title'] ??
          livestock['name'] ??
          (isShare ? 'Saham Ternak' : 'Hewan Ternak'),
    );

    return OrderItemData(
      id: _toInt(json['id']),
      livestockId: _toInt(json['livestockId']),
      shareId: json['shareId'] == null ? null : _toInt(json['shareId']),
      name: name,
      type: _string(livestock['type'] ?? livestock['animalType'] ?? '-'),
      breed: _string(
        livestock['breed'] ??
            share['breed'] ??
            (isShare ? 'Saham / Patungan' : '-'),
      ),
      weight: _formatWeight(
        livestock['weightKg'] ??
            livestock['weight'] ??
            livestock['weightKgValue'],
      ),
      imageUrl: _nullableString(
        livestock['imageUrl'] ?? livestock['image'] ?? livestock['thumbnail'],
      ),
      quantity: _toInt(json['quantity'], fallback: 1),
      price: _toInt(json['price']),
      subtotal: _toInt(json['subtotal']),
    );
  }
}

class OrderData {
  final int id;
  final String orderNumber;
  final OrderStatus status;
  final String orderType;
  final int totalAmount;
  final DateTime createdAt;
  final DateTime? expiresAt;
  final String? shippingAddress;
  final String? recipientName;
  final String? recipientAddress;
  final String? notes;
  final List<OrderItemData> items;

  const OrderData({
    required this.id,
    required this.orderNumber,
    required this.status,
    required this.orderType,
    required this.totalAmount,
    required this.createdAt,
    required this.items,
    this.expiresAt,
    this.shippingAddress,
    this.recipientName,
    this.recipientAddress,
    this.notes,
  });

  factory OrderData.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'];

    final items = rawItems is List
        ? rawItems
              .whereType<Map>()
              .map(
                (item) =>
                    OrderItemData.fromJson(Map<String, dynamic>.from(item)),
              )
              .toList()
        : <OrderItemData>[];

    return OrderData(
      id: _toInt(json['id']),
      orderNumber: _string(json['orderNumber'], fallback: '-'),
      status: _parseStatus(json['status']),
      orderType: _string(json['orderType'], fallback: 'sale'),
      totalAmount: _toInt(json['totalAmount']),
      createdAt:
          DateTime.tryParse(_string(json['createdAt']))?.toLocal() ??
          DateTime.now(),
      expiresAt: json['expiresAt'] == null
          ? null
          : DateTime.tryParse(_string(json['expiresAt']))?.toLocal(),
      shippingAddress: _nullableString(json['shippingAddress']),
      recipientName: _nullableString(json['recipientName']),
      recipientAddress: _nullableString(json['recipientAddress']),
      notes: _nullableString(json['notes']),
      items: items,
    );
  }

  bool get isOngoing =>
      status == OrderStatus.pending ||
      status == OrderStatus.paid ||
      status == OrderStatus.processing ||
      status == OrderStatus.shipped;

  String get statusLabel {
    switch (status) {
      case OrderStatus.pending:
        return 'Menunggu pembayaran';
      case OrderStatus.paid:
        return 'Pembayaran berhasil';
      case OrderStatus.processing:
        return 'Sedang diproses';
      case OrderStatus.shipped:
        return 'Dalam pengiriman';
      case OrderStatus.completed:
        return 'Pesanan selesai';
      case OrderStatus.cancelled:
        return 'Dibatalkan';
      case OrderStatus.expired:
        return 'Kedaluwarsa';
    }
  }

  Color get statusColor {
    switch (status) {
      case OrderStatus.pending:
        return const Color(0xFFB7791F);
      case OrderStatus.paid:
      case OrderStatus.processing:
        return const Color(0xFF2563A6);
      case OrderStatus.shipped:
      case OrderStatus.completed:
        return const Color(0xFF287A46);
      case OrderStatus.cancelled:
      case OrderStatus.expired:
        return const Color(0xFFB54747);
    }
  }

  Color get statusBackground {
    switch (status) {
      case OrderStatus.pending:
        return const Color(0xFFFFF3D8);
      case OrderStatus.paid:
      case OrderStatus.processing:
        return const Color(0xFFEAF2FC);
      case OrderStatus.shipped:
      case OrderStatus.completed:
        return const Color(0xFFE8F5EC);
      case OrderStatus.cancelled:
      case OrderStatus.expired:
        return const Color(0xFFFCECEC);
    }
  }
}

class PesananPage extends StatefulWidget {
  const PesananPage({super.key});

  @override
  State<PesananPage> createState() => _PesananPageState();
}

class _PesananPageState extends State<PesananPage> {
  static const Color green = Color(0xFF2B4234);
  static const Color darkGreen = Color(0xFF1D3025);
  static const Color background = Color(0xFFF5F7F4);

  bool _isCheckingAuth = true;
  bool _isLoggedIn = false;
  bool _isLoading = false;

  String _searchQuery = '';
  OrderFilter _selectedFilter = OrderFilter.semua;

  List<OrderData> _orders = [];

  Timer? _countdownTimer;
  Timer? _refreshTimer;

  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _refreshTimer?.cancel();
    super.dispose();
  }

  Future<void> _initialize() async {
    final token = await AuthService.getToken();

    if (!mounted) return;

    setState(() {
      _isLoggedIn = token != null && token.isNotEmpty;
      _isCheckingAuth = false;
    });

    if (_isLoggedIn) {
      await _loadOrders();
      _startTimers();
    }
  }

  void _startTimers() {
    _countdownTimer?.cancel();
    _refreshTimer?.cancel();

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;

      setState(() {});

      final hasExpiredPending = _orders.any(
        (order) =>
            order.status == OrderStatus.pending &&
            order.expiresAt != null &&
            !order.expiresAt!.isAfter(DateTime.now()),
      );

      if (hasExpiredPending) {
        _loadOrders(showLoading: false);
      }
    });

    // Periksa status dari backend secara berkala.
    _refreshTimer = Timer.periodic(
      const Duration(seconds: 20),
      (_) => _loadOrders(showLoading: false),
    );
  }

  Future<void> _loadOrders({bool showLoading = true}) async {
    if (showLoading && mounted) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    }

    try {
      final token = await AuthService.getToken();

      if (token == null || token.isEmpty) {
        if (!mounted) return;

        setState(() {
          _isLoggedIn = false;
          _isLoading = false;
        });
        return;
      }

      final response = await http
          .get(
            Uri.parse('${ApiConfig.baseUrl}/orders/me'),
            headers: {
              'Authorization': 'Bearer $token',
              'Accept': 'application/json',
            },
          )
          .timeout(const Duration(seconds: 25));

      if (response.statusCode == 401 || response.statusCode == 403) {
        throw Exception('Sesi login berakhir. Silakan login kembali.');
      }

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception(
          _extractMessage(response.body) ??
              'Gagal mengambil pesanan (${response.statusCode})',
        );
      }

      final decoded = jsonDecode(response.body);
      final data = _unwrapData(decoded);

      if (data is! List) {
        throw Exception('Format data pesanan dari server tidak sesuai.');
      }

      final parsedOrders = data
          .whereType<Map>()
          .map((item) => OrderData.fromJson(Map<String, dynamic>.from(item)))
          .toList();

      if (!mounted) return;

      setState(() {
        _orders = parsedOrders;
        _isLoading = false;
        _errorMessage = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  dynamic _unwrapData(dynamic response) {
    if (response is Map) {
      if (response.containsKey('data')) {
        return _unwrapData(response['data']);
      }

      if (response.containsKey('result')) {
        return _unwrapData(response['result']);
      }
    }

    return response;
  }

  String? _extractMessage(String body) {
    try {
      final decoded = jsonDecode(body);

      if (decoded is Map) {
        return _nullableString(decoded['message'] ?? decoded['error']);
      }
    } catch (_) {}

    return null;
  }

  List<OrderData> get _filteredOrders {
    Iterable<OrderData> result = _orders;

    switch (_selectedFilter) {
      case OrderFilter.semua:
        break;
      case OrderFilter.berlangsung:
        result = result.where((order) => order.isOngoing);
        break;
      case OrderFilter.selesai:
        result = result.where((order) => order.status == OrderStatus.completed);
        break;
      case OrderFilter.dibatalkan:
        result = result.where(
          (order) =>
              order.status == OrderStatus.cancelled ||
              order.status == OrderStatus.expired,
        );
        break;
    }

    final query = _searchQuery.trim().toLowerCase();

    if (query.isNotEmpty) {
      result = result.where((order) {
        final numberMatch = order.orderNumber.toLowerCase().contains(query);

        final itemMatch = order.items.any(
          (item) =>
              item.name.toLowerCase().contains(query) ||
              item.breed.toLowerCase().contains(query),
        );

        return numberMatch || itemMatch;
      });
    }

    return result.toList();
  }

  int _countFor(OrderFilter filter) {
    switch (filter) {
      case OrderFilter.semua:
        return _orders.length;
      case OrderFilter.berlangsung:
        return _orders.where((order) => order.isOngoing).length;
      case OrderFilter.selesai:
        return _orders
            .where((order) => order.status == OrderStatus.completed)
            .length;
      case OrderFilter.dibatalkan:
        return _orders
            .where(
              (order) =>
                  order.status == OrderStatus.cancelled ||
                  order.status == OrderStatus.expired,
            )
            .length;
    }
  }

  int get _ongoingCount => _orders.where((order) => order.isOngoing).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: _isCheckingAuth
            ? const Center(child: CircularProgressIndicator(color: green))
            : !_isLoggedIn
            ? _buildGuestState()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  Expanded(
                    child: RefreshIndicator(
                      color: green,
                      onRefresh: _loadOrders,
                      child: _buildMainContent(),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildMainContent() {
    if (_errorMessage != null && _orders.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 100),
          const Icon(Icons.cloud_off_outlined, size: 55, color: green),
          const SizedBox(height: 15),
          const Text(
            'Tidak dapat memuat pesanan',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: darkGreen,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _errorMessage!,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 18),
          Center(
            child: ElevatedButton.icon(
              onPressed: _loadOrders,
              icon: const Icon(Icons.refresh),
              label: const Text('Coba lagi'),
              style: ElevatedButton.styleFrom(
                backgroundColor: green,
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      );
    }

    if (_isLoading && _orders.isEmpty) {
      return const Center(child: CircularProgressIndicator(color: green));
    }

    final orders = _filteredOrders;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      children: [
        _buildOverview(),
        const SizedBox(height: 18),
        _buildSearchField(),
        const SizedBox(height: 18),
        _buildFilterSection(),
        const SizedBox(height: 12),

        if (_errorMessage != null)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3D8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Gagal memperbarui data: $_errorMessage',
              style: const TextStyle(fontSize: 11),
            ),
          ),

        if (orders.isEmpty)
          _buildEmptyState()
        else
          ...orders.map(
            (order) => Padding(
              padding: const EdgeInsets.only(bottom: 13),
              child: _buildOrderCard(order),
            ),
          ),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pesanan Saya',
                  style: TextStyle(
                    color: darkGreen,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Pantau transaksi dan pembayaran ternakmu',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: _loadOrders,
            icon: const Icon(Icons.refresh_rounded, color: green),
            tooltip: 'Perbarui pesanan',
          ),
        ],
      ),
    );
  }

  Widget _buildGuestState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.shopping_bag_outlined, color: green, size: 60),
              const SizedBox(height: 16),
              const Text(
                'Login untuk Melihat Pesanan',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Masuk ke akunmu untuk melihat status pembayaran dan riwayat pesanan.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    await AuthGuard.requireLogin(context);
                    await _initialize();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Login Sekarang'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverview() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: green,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pesanan yang perlu dipantau',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$_ongoingCount pesanan berlangsung',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.receipt_long_outlined,
            color: Colors.white,
            size: 34,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      onChanged: (value) {
        setState(() => _searchQuery = value);
      },
      decoration: InputDecoration(
        hintText: 'Cari nomor pesanan atau nama hewan',
        hintStyle: const TextStyle(fontSize: 12),
        prefixIcon: const Icon(Icons.search, color: green),
        suffixIcon: _searchQuery.isEmpty
            ? null
            : IconButton(
                onPressed: () {
                  setState(() => _searchQuery = '');
                },
                icon: const Icon(Icons.close),
              ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(color: Color(0xFFE8ECE7)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(color: Color(0xFFE8ECE7)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(color: green),
        ),
      ),
    );
  }

  Widget _buildFilterSection() {
    const filters = OrderFilter.values;

    const labels = {
      OrderFilter.semua: 'Semua',
      OrderFilter.berlangsung: 'Berlangsung',
      OrderFilter.selesai: 'Selesai',
      OrderFilter.dibatalkan: 'Batal / Expired',
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Riwayat pesanan',
          style: TextStyle(
            color: darkGreen,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: filters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final filter = filters[index];
              final selected = _selectedFilter == filter;

              return InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () {
                  setState(() => _selectedFilter = filter);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: selected ? green : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: selected ? green : const Color(0xFFE5EAE4),
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        labels[filter]!,
                        style: TextStyle(
                          color: selected ? Colors.white : darkGreen,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${_countFor(filter)}',
                        style: TextStyle(
                          color: selected ? Colors.white : green,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    final searching = _searchQuery.trim().isNotEmpty;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 45, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          const Icon(Icons.receipt_long_outlined, size: 48, color: green),
          const SizedBox(height: 14),
          Text(
            searching ? 'Pesanan tidak ditemukan' : 'Belum ada pesanan',
            style: const TextStyle(
              color: darkGreen,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            searching
                ? 'Coba kata kunci yang berbeda.'
                : 'Pesanan yang kamu buat akan muncul di sini.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderCard(OrderData order) {
    final firstItem = order.items.isEmpty ? null : order.items.first;

    final remaining = order.expiresAt == null
        ? Duration.zero
        : order.expiresAt!.difference(DateTime.now());

    final canPay =
        order.status == OrderStatus.pending &&
        order.expiresAt != null &&
        remaining.inSeconds > 0;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFE8ECE7)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.receipt_outlined, color: green, size: 17),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  order.orderNumber,
                  style: const TextStyle(
                    color: darkGreen,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              _statusBadge(order),
            ],
          ),
          const Divider(height: 22),
          if (firstItem != null)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _productImage(firstItem.imageUrl),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        firstItem.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: darkGreen,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${firstItem.type} • ${firstItem.breed}',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${firstItem.quantity} item',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 11,
                        ),
                      ),
                      if (order.items.length > 1)
                        Text(
                          '+ ${order.items.length - 1} item lainnya',
                          style: const TextStyle(
                            color: green,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            )
          else
            const Text(
              'Informasi item tidak tersedia',
              style: TextStyle(fontSize: 12),
            ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F8F5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                _infoRow('Tanggal pesanan', _formatDate(order.createdAt)),
                const SizedBox(height: 8),
                _infoRow('Jumlah item', '${order.items.length} item'),
                const Divider(height: 18),
                _infoRow(
                  'Total transaksi',
                  _formatRupiah(order.totalAmount),
                  bold: true,
                ),
              ],
            ),
          ),
          if (order.status == OrderStatus.pending) ...[
            const SizedBox(height: 12),
            _buildCountdown(order),
          ],
          const SizedBox(height: 13),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _openDetail(order),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: green,
                    side: const BorderSide(color: green),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Detail', style: TextStyle(fontSize: 11)),
                ),
              ),
              if (canPay) ...[
                const SizedBox(width: 9),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _payOrder(order),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: green,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Bayar sekarang',
                      style: TextStyle(fontSize: 11),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCountdown(OrderData order) {
    if (order.expiresAt == null) {
      return const SizedBox.shrink();
    }

    final remaining = order.expiresAt!.difference(DateTime.now());

    if (remaining.inSeconds <= 0) {
      return Container(
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: const Color(0xFFFCECEC),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Row(
          children: [
            Icon(Icons.timer_off_outlined, color: Colors.red, size: 18),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Waktu reservasi habis. Memperbarui status pesanan...',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final hours = remaining.inHours.toString().padLeft(2, '0');
    final minutes = (remaining.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (remaining.inSeconds % 60).toString().padLeft(2, '0');

    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3D8),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(Icons.timer_outlined, color: Color(0xFFB7791F), size: 19),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Selesaikan pembayaran sebelum',
              style: TextStyle(
                color: Color(0xFF8A5A13),
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            '$hours:$minutes:$seconds',
            style: const TextStyle(
              color: Color(0xFF8A5A13),
              fontSize: 13,
              fontWeight: FontWeight.w900,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(OrderData order) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: order.statusBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        order.statusLabel,
        style: TextStyle(
          color: order.statusColor,
          fontSize: 9,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _productImage(String? url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(11),
      child: Container(
        width: 78,
        height: 78,
        color: const Color(0xFFE9EEE7),
        child: url == null || url.isEmpty
            ? const Icon(Icons.pets_outlined, color: green, size: 30)
            : Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.pets_outlined, color: green, size: 30),
              ),
      ),
    );
  }

  Widget _infoRow(String label, String value, {bool bold = false}) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: darkGreen,
            fontSize: 11,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Future<void> _payOrder(OrderData order) async {
    final remaining = order.expiresAt?.difference(DateTime.now());

    if (remaining == null || remaining.inSeconds <= 0) {
      _showMessage('Waktu pembayaran sudah habis.');
      await _loadOrders();
      return;
    }

    final token = await AuthService.getToken();

    if (token == null || token.isEmpty) {
      _showMessage('Silakan login kembali.');
      return;
    }

    _showLoadingDialog('Menyiapkan pembayaran Midtrans...');

    try {
      final response = await http
          .post(
            Uri.parse('${ApiConfig.baseUrl}/payments/${order.id}'),
            headers: {
              'Authorization': 'Bearer $token',
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
          )
          .timeout(const Duration(seconds: 30));

      if (!mounted) return;
      Navigator.of(context, rootNavigator: true).pop();

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception(
          _extractMessage(response.body) ??
              'Gagal membuat pembayaran (${response.statusCode})',
        );
      }

      final decoded = jsonDecode(response.body);
      final data = _unwrapData(decoded);

      if (data is! Map) {
        throw Exception('Respons pembayaran tidak valid.');
      }

      final redirectUrl = _nullableString(data['redirectUrl']);

      if (redirectUrl == null || redirectUrl.isEmpty) {
        throw Exception('URL pembayaran Midtrans tidak ditemukan.');
      }

      final uri = Uri.tryParse(redirectUrl);

      if (uri == null || (uri.scheme != 'https' && uri.scheme != 'http')) {
        throw Exception('URL pembayaran tidak valid.');
      }

      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);

      if (!opened) {
        throw Exception('Tidak dapat membuka halaman pembayaran.');
      }

      if (!mounted) return;

      // Ketika pengguna kembali ke aplikasi, ambil status terbaru.
      await _loadOrders(showLoading: false);
    } catch (e) {
      if (!mounted) return;

      if (Navigator.of(context, rootNavigator: true).canPop()) {
        Navigator.of(context, rootNavigator: true).pop();
      }

      _showMessage(e.toString().replaceFirst('Exception: ', ''));
    }
  }

  void _showLoadingDialog(String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(color: green),
            const SizedBox(width: 18),
            Expanded(
              child: Text(message, style: const TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void _openDetail(OrderData order) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OrderDetailPage(order: order)),
    ).then((_) => _loadOrders(showLoading: false));
  }
}

// ============================================================
// DETAIL PESANAN
// ============================================================

class OrderDetailPage extends StatelessWidget {
  final OrderData order;

  const OrderDetailPage({super.key, required this.order});

  static const Color green = Color(0xFF2B4234);
  static const Color darkGreen = Color(0xFF1D3025);
  static const Color background = Color(0xFFF5F7F4);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: darkGreen,
        elevation: 0,
        title: const Text(
          'Detail Pesanan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Nomor transaksi',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
                const SizedBox(height: 5),
                Text(
                  order.orderNumber,
                  style: const TextStyle(
                    color: darkGreen,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 13),
                _statusBadge(order),
                const Divider(height: 25),
                _detailRow('Tanggal', _formatDate(order.createdAt)),
                _detailRow('Jenis pesanan', order.orderType.toUpperCase()),
                _detailRow(
                  'Total pembayaran',
                  _formatRupiah(order.totalAmount),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _sectionTitle('Item pesanan'),
          const SizedBox(height: 10),
          ...order.items.map(
            (item) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: 65,
                      height: 65,
                      color: const Color(0xFFE9EEE7),
                      child: item.imageUrl == null
                          ? const Icon(Icons.pets, color: green)
                          : Image.network(
                              item.imageUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.pets, color: green),
                            ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          style: const TextStyle(
                            color: darkGreen,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${item.type} • ${item.breed}',
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${item.quantity} × ${_formatRupiah(item.price)}',
                          style: const TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    _formatRupiah(item.subtotal),
                    style: const TextStyle(
                      color: darkGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          _sectionTitle('Informasi pengiriman'),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _detailRow('Nama penerima', order.recipientName ?? '-'),
                _detailRow(
                  'Alamat penerima',
                  order.recipientAddress ?? order.shippingAddress ?? '-',
                ),
                _detailRow('Catatan', order.notes ?? '-'),
              ],
            ),
          ),
          const SizedBox(height: 25),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: darkGreen,
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 125,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey, fontSize: 11),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: darkGreen,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(OrderData order) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: order.statusBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        order.statusLabel,
        style: TextStyle(
          color: order.statusColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// ============================================================
// HELPER
// ============================================================

Map<String, dynamic> _asMap(dynamic value) {
  if (value is Map) {
    return Map<String, dynamic>.from(value);
  }
  return {};
}

String _string(dynamic value, {String fallback = '-'}) {
  if (value == null) return fallback;
  final result = value.toString().trim();
  return result.isEmpty ? fallback : result;
}

String? _nullableString(dynamic value) {
  if (value == null) return null;
  final result = value.toString().trim();
  return result.isEmpty ? null : result;
}

int _toInt(dynamic value, {int fallback = 0}) {
  if (value == null) return fallback;
  if (value is int) return value;
  if (value is double) return value.round();
  return int.tryParse(value.toString()) ??
      double.tryParse(value.toString())?.round() ??
      fallback;
}

String _formatWeight(dynamic value) {
  if (value == null) return '-';

  final number = double.tryParse(value.toString());
  if (number == null) return value.toString();

  return '${number.toStringAsFixed(number % 1 == 0 ? 0 : 1)} kg';
}

OrderStatus _parseStatus(dynamic value) {
  switch (_string(value).toLowerCase()) {
    case 'pending':
      return OrderStatus.pending;
    case 'paid':
      return OrderStatus.paid;
    case 'processing':
      return OrderStatus.processing;
    case 'shipped':
      return OrderStatus.shipped;
    case 'completed':
      return OrderStatus.completed;
    case 'cancelled':
      return OrderStatus.cancelled;
    case 'expired':
      return OrderStatus.expired;
    default:
      return OrderStatus.pending;
  }
}

String _formatRupiah(int value) {
  final formatted = value.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => '.',
  );
  return 'Rp $formatted';
}

String _formatDate(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  return '${date.day} ${months[date.month - 1]} ${date.year}';
}
