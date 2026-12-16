// ignore_for_file: unnecessary_underscores

import 'package:flutter/material.dart';
import 'package:frontend_capston/features/services/presentation/pages/rawat_page.dart';
import 'package:frontend_capston/features/transactions/presentation/pages/tracking_page.dart';
import 'package:frontend_capston/services/auth_service.dart';
import 'package:frontend_capston/core/auth_guard.dart';

enum OrderStatus { pending, paid, processing, shipped, completed, cancelled }

enum OrderFilter { semua, berlangsung, selesai, dibatalkan }

enum OrderDetailType { tracking, rawat }

class _Order {
  final int id;
  final String orderNumber;
  final OrderStatus status;
  final String orderType;
  final String livestockName;
  final String animalType;
  final String breed;
  final String weight;
  final String sellerName;
  final String sellerLocation;
  final String? imageUrl;
  final int totalAmount;
  final DateTime createdAt;
  final String? shippingAddress;
  final String? paymentLabel;
  final String? progressLabel;
  final double? progress;
  final OrderDetailType detailType;

  const _Order({
    required this.id,
    required this.orderNumber,
    required this.status,
    required this.orderType,
    required this.livestockName,
    required this.animalType,
    required this.breed,
    required this.weight,
    required this.sellerName,
    required this.sellerLocation,
    required this.totalAmount,
    required this.createdAt,
    this.imageUrl,
    this.shippingAddress,
    this.paymentLabel,
    this.progressLabel,
    this.progress,
    this.detailType = OrderDetailType.tracking,
  });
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
        return 'Pesanan dibatalkan';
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
        return const Color(0xFF0B7650);
      case OrderStatus.completed:
        return const Color(0xFF287A46);
      case OrderStatus.cancelled:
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
        return const Color(0xFFFCECEC);
    }
  }

  String get progressDescription {
    switch (status) {
      case OrderStatus.pending:
        return 'Selesaikan pembayaran agar pesanan dapat diproses.';
      case OrderStatus.paid:
        return 'Pembayaran diterima. Pesanan menunggu diproses peternak.';
      case OrderStatus.processing:
        return 'Peternak sedang menyiapkan hewan pesananmu.';
      case OrderStatus.shipped:
        return 'Pesanan sedang dalam perjalanan menuju tujuan.';
      case OrderStatus.completed:
        return 'Transaksi telah selesai.';
      case OrderStatus.cancelled:
        return 'Pesanan ini telah dibatalkan.';
    }
  }
}

class PesananPage extends StatefulWidget {
  const PesananPage({super.key});

  @override
  State<PesananPage> createState() => _PesananPageState();
}

class _PesananPageState extends State<PesananPage> {
  static const Color _green = Color(0xFF2B4234);
  static const Color _greenDark = Color(0xFF1D3025);
  static const Color _pageBackground = Color(0xFFF5F7F4);

  bool _isLoggedIn = false;
  bool _isCheckingAuth = true;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final token = await AuthService.getToken();

    if (!mounted) return;

    setState(() {
      _isLoggedIn = token != null && token.isNotEmpty;
      _isCheckingAuth = false;
    });
  }

  OrderFilter _selectedFilter = OrderFilter.semua;
  String _searchQuery = '';
  final List<_Order> _previewOrders = [
    _Order(
      id: 1,
      orderNumber: 'INV-20261208-0001',
      status: OrderStatus.shipped,
      orderType: 'sale',
      livestockName: 'Sapi Limousin',
      animalType: 'Sapi',
      breed: 'Limousin',
      weight: '420 kg',
      sellerName: 'Peternakan Berkah Ternak',
      sellerLocation: 'Rajegwesi, Tegal',
      totalAmount: 29100000,
      createdAt: DateTime(2026, 12, 6),
      shippingAddress: 'Masjid Al-Falah, Kebayoran Baru',
      paymentLabel: 'Pembayaran terverifikasi',
    ),
    _Order(
      id: 2,
      orderNumber: 'INV-20261207-0002',
      status: OrderStatus.processing,
      orderType: 'sale',
      livestockName: 'Sapi Simental',
      animalType: 'Sapi',
      breed: 'Simental',
      weight: '450 kg',
      sellerName: 'Kandang Makmur',
      sellerLocation: 'Dukuhturi, Tegal',
      totalAmount: 4250000,
      createdAt: DateTime(2026, 12, 7),
      paymentLabel: 'Pembayaran terverifikasi',
    ),
    _Order(
      id: 3,
      orderNumber: 'INV-20261205-0003',
      status: OrderStatus.pending,
      orderType: 'sale',
      livestockName: 'Domba Garut',
      animalType: 'Domba',
      breed: 'Garut',
      weight: '34,5 kg',
      sellerName: 'Kandang Wedus',
      sellerLocation: 'Pagedangan, Tegal',
      totalAmount: 2850000,
      createdAt: DateTime(2026, 12, 5),
      paymentLabel: 'Menunggu pembayaran',
    ),
    _Order(
      id: 4,
      orderNumber: 'INV-20261128-0004',
      status: OrderStatus.completed,
      orderType: 'sale',
      livestockName: 'Kambing Jawa Randu',
      animalType: 'Kambing',
      breed: 'Jawa Randu',
      weight: '32 kg',
      sellerName: 'Peternakan Sumber Rezeki',
      sellerLocation: 'Slawi, Tegal',
      totalAmount: 3250000,
      createdAt: DateTime(2026, 11, 28),
      paymentLabel: 'Lunas',
    ),
    _Order(
      id: 5,
      orderNumber: 'INV-20261120-0005',
      status: OrderStatus.cancelled,
      orderType: 'sale',
      livestockName: 'Domba Ekor Gemuk',
      animalType: 'Domba',
      breed: 'Ekor Gemuk',
      weight: '38 kg',
      sellerName: 'Kandang Barokah',
      sellerLocation: 'Adiwerna, Tegal',
      totalAmount: 3100000,
      createdAt: DateTime(2026, 11, 20),
      paymentLabel: 'Dibatalkan',
    ),
  ];

  List<_Order> get _filteredOrders {
    Iterable<_Order> result = _previewOrders;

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
        result = result.where((order) => order.status == OrderStatus.cancelled);
        break;
    }

    final query = _searchQuery.trim().toLowerCase();
    if (query.isNotEmpty) {
      result = result.where(
        (order) =>
            order.orderNumber.toLowerCase().contains(query) ||
            order.livestockName.toLowerCase().contains(query) ||
            order.sellerName.toLowerCase().contains(query),
      );
    }

    return result.toList();
  }

  int _countFor(OrderFilter filter) {
    switch (filter) {
      case OrderFilter.semua:
        return _previewOrders.length;
      case OrderFilter.berlangsung:
        return _previewOrders.where((order) => order.isOngoing).length;
      case OrderFilter.selesai:
        return _previewOrders
            .where((order) => order.status == OrderStatus.completed)
            .length;
      case OrderFilter.dibatalkan:
        return _previewOrders
            .where((order) => order.status == OrderStatus.cancelled)
            .length;
    }
  }

  int get _ongoingCount =>
      _previewOrders.where((order) => order.isOngoing).length;

  @override
  Widget build(BuildContext context) {
    final orders = _filteredOrders;

    return Scaffold(
      backgroundColor: _pageBackground,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),

            Expanded(
              child: _isCheckingAuth
                  ? const Center(
                      child: CircularProgressIndicator(color: _green),
                    )
                  : !_isLoggedIn
                  ? _buildGuestState()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSearchField(),
                        _buildOverview(),
                        _buildFilterSection(),

                        Expanded(
                          child: orders.isEmpty
                              ? _buildEmptyState()
                              : ListView.separated(
                                  padding: const EdgeInsets.fromLTRB(
                                    16,
                                    8,
                                    16,
                                    24,
                                  ),
                                  itemCount: orders.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 12),
                                  itemBuilder: (context, index) =>
                                      _buildOrderCard(orders[index]),
                                ),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // Header halaman.
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pesanan Saya',
                  style: TextStyle(
                    color: _greenDark,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Pantau transaksi dan status hewan pesananmu',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
              ],
            ),
          ),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.receipt_long_outlined, color: _green),
          ),
        ],
      ),
    );
  }

  Widget _buildGuestState() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFE9EDE8)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 82,
                height: 82,
                decoration: const BoxDecoration(
                  color: Color(0xFFE9EFE8),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.shopping_bag_outlined,
                  size: 38,
                  color: _green,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Login untuk Melihat Pesanan',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _greenDark,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Masuk ke akunmu terlebih dahulu untuk melihat '
                'status pembelian, memantau pengiriman, dan '
                'mengakses riwayat pesanan.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 22),

              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: () async {
                    await AuthGuard.requireLogin(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _green,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Login Sekarang',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Pencarian lokal; nantinya bisa dipindahkan menjadi query parameter API.
  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: const Color(0xFFE8ECE7)),
        ),
        child: TextField(
          onChanged: (value) => setState(() => _searchQuery = value),
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: 'Cari nomor pesanan atau nama hewan',
            hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 12),
            prefixIcon: const Icon(Icons.search, size: 20, color: _green),
            suffixIcon: _searchQuery.isEmpty
                ? null
                : IconButton(
                    onPressed: () => setState(() => _searchQuery = ''),
                    icon: const Icon(Icons.close, size: 18),
                  ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 13),
          ),
        ),
      ),
    );
  }

  // Ringkasan jumlah pesanan aktif.
  Widget _buildOverview() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _green,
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
                      color: Colors.white.withValues(alpha: 0.78),
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '$_ongoingCount pesanan berlangsung',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.local_shipping_outlined,
                color: Colors.white,
                size: 23,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Filter chip dengan jumlah data dari masing-masing kategori.
  Widget _buildFilterSection() {
    const filters = [
      OrderFilter.semua,
      OrderFilter.berlangsung,
      OrderFilter.selesai,
      OrderFilter.dibatalkan,
    ];
    const labels = {
      OrderFilter.semua: 'Semua',
      OrderFilter.berlangsung: 'Berlangsung',
      OrderFilter.selesai: 'Selesai',
      OrderFilter.dibatalkan: 'Dibatalkan',
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(18, 0, 18, 10),
          child: Text(
            'Riwayat pesanan',
            style: TextStyle(
              color: _greenDark,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        SizedBox(
          height: 38,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: filters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final filter = filters[index];
              final selected = _selectedFilter == filter;
              final count = _countFor(filter);

              return InkWell(
                borderRadius: BorderRadius.circular(22),
                onTap: () => setState(() => _selectedFilter = filter),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: selected ? _green : Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: selected ? _green : const Color(0xFFE5EAE4),
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        labels[filter]!,
                        style: TextStyle(
                          color: selected ? Colors.white : _greenDark,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? Colors.white.withValues(alpha: 0.18)
                              : const Color(0xFFF0F3EF),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '$count',
                          style: TextStyle(
                            color: selected ? Colors.white : _green,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  // Kartu kosong ketika hasil filter atau pencarian tidak ditemukan.
  Widget _buildEmptyState() {
    final hasSearch = _searchQuery.trim().isNotEmpty;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: const BoxDecoration(
                color: Color(0xFFE9EFE8),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.receipt_long_outlined,
                size: 34,
                color: _green,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              hasSearch ? 'Pesanan tidak ditemukan' : 'Belum ada pesanan',
              style: const TextStyle(
                color: _greenDark,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              hasSearch
                  ? 'Coba gunakan nomor transaksi atau nama hewan lain.'
                  : 'Pesanan yang kamu buat akan muncul di halaman ini.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  // Kartu pesanan dibuat konsisten untuk semua status transaksi.
  Widget _buildOrderCard(_Order order) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFE9EDE8)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  order.orderNumber,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _buildStatusBadge(order),
            ],
          ),
          const SizedBox(height: 13),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProductImage(order),
              const SizedBox(width: 12),
              Expanded(child: _buildProductInformation(order)),
            ],
          ),
          const SizedBox(height: 13),
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F8F5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.storefront_outlined,
                      size: 14,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        order.sellerName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _greenDark,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Total transaksi',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    Text(
                      _formatRupiah(order.totalAmount),
                      style: const TextStyle(
                        color: _greenDark,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  _formatDate(order.createdAt),
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 10),
                ),
              ),
              SizedBox(
                height: 36,
                child: ElevatedButton(
                  onPressed: () => _openDetail(order),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _green,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Detail pesanan',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Icon(Icons.arrow_forward_rounded, size: 14),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(_Order order) {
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
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _buildProductImage(_Order order) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 88,
        height: 88,
        child: order.imageUrl == null || order.imageUrl!.isEmpty
            ? Container(
                color: const Color(0xFFE9EEE7),
                child: const Icon(Icons.pets_outlined, color: _green, size: 34),
              )
            : Image.network(
                order.imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFFE9EEE7),
                  child: const Icon(Icons.pets_outlined, color: _green),
                ),
              ),
      ),
    );
  }

  Widget _buildProductInformation(_Order order) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          order.livestockName,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: _greenDark,
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          '${order.breed} • ${order.weight}',
          style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
        ),
        const SizedBox(height: 7),
        Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              color: Colors.grey.shade500,
              size: 13,
            ),
            const SizedBox(width: 3),
            Expanded(
              child: Text(
                order.sellerLocation,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 10),
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        Text(
          order.progressDescription,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: order.statusColor,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // TODO(API): Ganti navigasi demo ini dengan halaman detail yang menerima order.id.
  // Contoh: OrderDetailPage(orderId: order.id).
  void _openDetail(_Order order) {
    if (order.detailType == OrderDetailType.rawat) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const RawatTernakPage()),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TrackingPage()),
    );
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
}
