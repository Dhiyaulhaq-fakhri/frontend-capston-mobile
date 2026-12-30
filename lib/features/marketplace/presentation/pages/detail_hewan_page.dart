// ignore_for_file: deprecated_member_use

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:frontend_capston/core/api_config.dart';
import 'package:frontend_capston/features/marketplace/presentation/pages/chat_page.dart';
import 'package:frontend_capston/features/transactions/presentation/pages/checkout_page.dart';
import 'package:frontend_capston/features/livestock/presentation/pages/kandang_page.dart';

class DetailProdukPage extends StatefulWidget {
  final int livestockId;

  const DetailProdukPage({super.key, required this.livestockId});

  @override
  State<DetailProdukPage> createState() => _DetailProdukPageState();
}

class _DetailProdukPageState extends State<DetailProdukPage> {
  final Color primaryGreen = const Color(0xFF1B5E20);
  final Color darkGreen = const Color(0xFF0B3D20);
  final Color bgColor = const Color(0xFFF8F9FA);

  Map<String, dynamic>? _livestock;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadDetailProduk();
  }

  // Mengambil detail ternak berdasarkan ID dari katalog.
  Future<void> _loadDetailProduk() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/livestock/${widget.livestockId}'),
        headers: {'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        if (decoded['success'] == true && decoded['data'] != null) {
          if (!mounted) return;

          setState(() {
            _livestock = Map<String, dynamic>.from(decoded['data']);
            _isLoading = false;
          });
        } else {
          throw Exception(decoded['message'] ?? 'Data ternak tidak ditemukan');
        }
      } else {
        throw Exception(
          'Gagal mengambil detail ternak (${response.statusCode})',
        );
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  // Mengubah URL gambar backend menjadi URL lengkap.
  String _resolveImageUrl(String? path) {
    if (path == null || path.isEmpty) return '';

    if (path.startsWith('http://') || path.startsWith('https://')) {
      return path;
    }

    return '${ApiConfig.baseUrl}${path.startsWith('/') ? path : '/$path'}';
  }

  String _formatRupiah(dynamic value) {
    final number = double.tryParse(value?.toString() ?? '') ?? 0;
    final formatted = number.toStringAsFixed(0);
    final result = formatted.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );

    return 'Rp $result';
  }

  String _formatAge(dynamic value) {
    final months = int.tryParse(value?.toString() ?? '') ?? 0;

    if (months <= 0) return 'Tidak tersedia';

    final years = months ~/ 12;
    final remainingMonths = months % 12;

    if (years == 0) return '$remainingMonths Bulan';
    if (remainingMonths == 0) return '$years Tahun';

    return '$years Tahun $remainingMonths Bulan';
  }

  String _capitalize(String? value) {
    if (value == null || value.isEmpty) return 'Tidak tersedia';

    return value[0].toUpperCase() + value.substring(1);
  }

  List<dynamic> get _images {
    final images = List<dynamic>.from(_livestock?['images'] ?? []);

    images.sort((a, b) {
      final orderA = int.tryParse(a['order']?.toString() ?? '') ?? 0;
      final orderB = int.tryParse(b['order']?.toString() ?? '') ?? 0;
      return orderA.compareTo(orderB);
    });

    return images;
  }

  Map<String, dynamic> get _seller {
    return Map<String, dynamic>.from(_livestock?['seller'] ?? {});
  }

  int get _availableShares {
    final shares = List<dynamic>.from(_livestock?['shares'] ?? []);

    return shares.where((share) {
      return share['status']?.toString().toLowerCase() == 'available';
    }).length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: [
            Text(
              'Detail',
              style: TextStyle(
                color: primaryGreen,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const Text(
              'Detail hewan kurban',
              style: TextStyle(color: Colors.grey, fontSize: 11),
            ),
          ],
        ),
      ),
      body: _buildBody(),
      bottomNavigationBar: _isLoading || _livestock == null
          ? null
          : _buildBottomButton(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return Center(child: CircularProgressIndicator(color: primaryGreen));
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 48),
              const SizedBox(height: 12),
              const Text(
                'Gagal memuat detail ternak',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _loadDetailProduk,
                style: ElevatedButton.styleFrom(backgroundColor: darkGreen),
                child: const Text(
                  'Coba Lagi',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final livestock = _livestock!;

    return RefreshIndicator(
      onRefresh: _loadDetailProduk,
      color: primaryGreen,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProductImage(),
            const SizedBox(height: 16),

            // Judul dan harga
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    livestock['title']?.toString() ?? 'Nama ternak',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          _formatRupiah(livestock['price']),
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: primaryGreen,
                          ),
                        ),
                      ),
                      if (livestock['isShareable'] == true)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: darkGreen,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Sapi ${livestock['shareCount'] ?? 7} Jiwa',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: Colors.grey,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          livestock['location']?.toString() ??
                              'Lokasi tidak tersedia',
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Spesifikasi
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Spesifikasi & Karakteristik',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildSpecBox(
                          'JENIS HEWAN',
                          _capitalize(livestock['type']?.toString()),
                          livestock['breed']?.toString() ??
                              'Ras tidak tersedia',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildSpecBox(
                          'BOBOT HIDUP',
                          livestock['weightKg'] != null
                              ? '${livestock['weightKg']} kg'
                              : 'Tidak tersedia',
                          'Bobot ternak',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildSpecBox(
                          'UMUR TERNAK',
                          _formatAge(livestock['ageMonths']),
                          'Umur berdasarkan data peternak',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildSpecBox(
                          'JENIS KELAMIN',
                          _capitalize(livestock['gender']?.toString()),
                          'Jenis kelamin ternak',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Kondisi fisik dan kesehatan
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.health_and_safety,
                              color: primaryGreen,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Kondisi Fisik & Kesehatan',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          livestock['healthNote']?.toString().isNotEmpty == true
                              ? livestock['healthNote'].toString()
                              : 'Belum ada catatan kesehatan dari peternak.',
                          style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 12,
                            height: 1.5,
                          ),
                        ),
                        if (livestock['description'] != null &&
                            livestock['description'].toString().isNotEmpty) ...[
                          const SizedBox(height: 12),
                          const Text(
                            'Deskripsi Produk',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            livestock['description'].toString(),
                            style: const TextStyle(
                              color: Colors.black87,
                              fontSize: 12,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Informasi patungan
            if (livestock['isShareable'] == true)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _buildShareCard(),
              ),

            if (livestock['isShareable'] == true) const SizedBox(height: 16),

            // Informasi peternak
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _buildSellerCard(),
            ),

            const SizedBox(height: 16),

            // Garansi
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: darkGreen,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.verified_user, color: Colors.white, size: 24),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Garansi Akad Amanah',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Pastikan kondisi dan kesepakatan pembelian dikonfirmasi kepada peternak sebelum transaksi.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Foto produk dari backend.
  Widget _buildProductImage() {
    final images = _images;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: images.isNotEmpty
                ? Image.network(
                    _resolveImageUrl(images.first['url']?.toString()),
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _imagePlaceholder();
                    },
                  )
                : _imagePlaceholder(),
          ),
          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: darkGreen,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    color: Colors.white,
                    size: 14,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _capitalize(_livestock?['status']?.toString()),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      height: 250,
      width: double.infinity,
      color: Colors.grey.shade200,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.image_not_supported_outlined,
            color: Colors.grey,
            size: 48,
          ),
          SizedBox(height: 8),
          Text(
            'Foto ternak tidak tersedia',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecBox(String label, String value, String subValue) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 9,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 2),
          Text(
            subValue,
            style: const TextStyle(color: Colors.grey, fontSize: 10),
          ),
        ],
      ),
    );
  }

  // Informasi patungan diambil dari data livestock.
  Widget _buildShareCard() {
    final shareCount =
        int.tryParse(_livestock?['shareCount']?.toString() ?? '') ?? 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: lightGreenBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.groups, color: primaryGreen, size: 38),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Patungan hewan kurban',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(
                  'Dapat dibagi menjadi $shareCount bagian.',
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Text(
                  '$_availableShares bagian tersedia',
                  style: TextStyle(
                    fontSize: 11,
                    color: primaryGreen,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Informasi peternak berasal dari relasi seller.

  Widget _buildSellerCard() {
    final seller = _seller;

    final storeName = seller['storeName']?.toString() ?? 'Peternak';

    final rating =
        double.tryParse(seller['averageRating']?.toString() ?? '') ?? 0;

    final totalReviews =
        int.tryParse(seller['totalReviews']?.toString() ?? '') ?? 0;

    final isVerified = seller['status']?.toString().toLowerCase() == 'verified';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'PETERNAK / MITRA',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          // Profil peternak
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  storeName.isNotEmpty
                      ? storeName.substring(0, 1).toUpperCase()
                      : 'P',
                  style: TextStyle(
                    color: primaryGreen,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            storeName,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        if (isVerified)
                          Icon(Icons.verified, color: primaryGreen, size: 16),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: Color(0xFFFFA726),
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          rating.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Color(0xFFFFA726),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '$totalReviews ulasan',
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      isVerified
                          ? 'Mitra terverifikasi'
                          : 'Status mitra belum terverifikasi',
                      style: TextStyle(
                        color: isVerified ? primaryGreen : Colors.grey,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Deskripsi peternak
          if (seller['description'] != null &&
              seller['description'].toString().isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              seller['description'].toString(),
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ],

          const SizedBox(height: 16),

          // Tombol navigasi
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    final farmerId = seller['id'];

                    if (farmerId == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Data peternak tidak ditemukan'),
                        ),
                      );
                      return;
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            KandangPage(farmerId: farmerId.toString()),
                      ),
                    );
                  },
                  icon: const Icon(Icons.storefront, size: 16),
                  label: const Text(
                    'Kunjungi Kandang',
                    style: TextStyle(fontSize: 11),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: darkGreen,
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    final farmerId = seller['id'];

                    if (farmerId == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Data peternak tidak ditemukan'),
                        ),
                      );
                      return;
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatPage(
                          farmerId: int.parse(farmerId.toString()),
                          storeName: storeName,
                          livestock: _livestock ?? {},
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.chat_bubble_outline, size: 16),
                  label: const Text(
                    'Chat Peternak',
                    style: TextStyle(fontSize: 11),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: darkGreen,
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton() {
    final isAvailable =
        _livestock?['status']?.toString().toLowerCase() == 'available';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: isAvailable
                ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CheckoutQurbanPage(
                          livestockId: widget.livestockId,
                          livestock: _livestock!,
                        ),
                      ),
                    );
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB8860B),
              disabledBackgroundColor: Colors.grey,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              isAvailable ? 'Beli Sekarang' : 'Ternak Tidak Tersedia',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

const Color lightGreenBg = Color(0xFFE8F5E9);
