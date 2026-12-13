
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../../../core/api_config.dart';
import '../../../marketplace/presentation/pages/chat_page.dart';

class KandangPage extends StatefulWidget {
  final String farmerId;

  const KandangPage({
    super.key,
    required this.farmerId,
  });

  @override
  State<KandangPage> createState() => _KandangPageState();
}

class _KandangPageState extends State<KandangPage> {
  final Color primaryGreen = const Color(0xFF0F5D3B);
  final Color lightGreen = const Color(0xFFE8F5E9);
  final Color bgColor = const Color(0xFFF8F9FA);

  int _selectedFilterIndex = 0;
  bool _isLoading = true;
  bool _usingMockData = false;
  String? _errorMessage;

  List<Map<String, dynamic>> _livestock = [];

  Map<String, dynamic> _farmer = {};

  final List<Map<String, dynamic>> _mockLivestock = [
    {
      'title': 'Simental Grade A',
      'type': 'Sapi',
      'breed': 'Simental',
      'price': 22400000,
      'weightKg': 420.5,
      'images': [],
    },
    {
      'title': 'Limousin Kontes',
      'type': 'Sapi',
      'breed': 'Limousin',
      'price': 31500000,
      'weightKg': 552,
      'images': [],
    },
    {
      'title': 'Garut Tanduk Mewah',
      'type': 'Kambing',
      'breed': 'Garut',
      'price': 4250000,
      'weightKg': 42,
      'images': [],
    },
    {
      'title': 'Etawa Musinnah',
      'type': 'Kambing',
      'breed': 'Etawa',
      'price': 3650000,
      'weightKg': 38,
      'images': [],
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadKandang();
  }

  Future<void> _loadKandang() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/livestock'),
      );

      if (response.statusCode != 200) {
        throw Exception('Gagal mengambil data kandang');
      }

      final decoded = jsonDecode(response.body);
      final List<dynamic> allLivestock = decoded['data'] ?? [];

      final List<Map<String, dynamic>> farmerLivestock = [];

      for (final item in allLivestock) {
        final livestock = Map<String, dynamic>.from(item);
        final seller = livestock['seller'];

        if (seller == null) continue;

        final sellerId = seller['id']?.toString();

        if (sellerId == widget.farmerId) {
          farmerLivestock.add(livestock);

          if (_farmer.isEmpty) {
            _farmer = Map<String, dynamic>.from(seller);
          }
        }
      }

      if (!mounted) return;

      setState(() {
        _livestock = farmerLivestock;
        _usingMockData = false;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _livestock = _mockLivestock;
        _farmer = {
          'storeName': 'Berkah Farm',
          'averageRating': 4.9,
          'totalReviews': 120,
          'description': 'Peternakan terpercaya dan berkualitas.',
        };
        _usingMockData = true;
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  List<Map<String, dynamic>> get _filteredLivestock {
    if (_selectedFilterIndex == 0) return _livestock;

    return _livestock.where((item) {
      final type = (item['type'] ?? '').toString().toLowerCase();

      if (_selectedFilterIndex == 1) {
        return type.contains('sapi');
      }

      return type.contains('kambing') ||
          type.contains('domba');
    }).toList();
  }

  String _formatPrice(dynamic value) {
    final price = num.tryParse(value.toString()) ?? 0;
    final formatted = price.toInt().toString();

    final result = formatted.replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    );

    return 'Rp $result';
  }

  String _resolveImage(dynamic images) {
    if (images is! List || images.isEmpty) return '';

    final sortedImages = List<dynamic>.from(images);

    sortedImages.sort((a, b) {
      final orderA = a['order'] ?? 0;
      final orderB = b['order'] ?? 0;
      return orderA.compareTo(orderB);
    });

    final url = sortedImages.first['url']?.toString() ?? '';

    if (url.isEmpty) return '';

    if (url.startsWith('http')) return url;

    return '${ApiConfig.baseUrl}$url';
  }

  @override
  Widget build(BuildContext context) {
    final storeName =
        _farmer['storeName']?.toString() ?? 'Kandang Peternak';

    final rating =
        _farmer['averageRating']?.toString() ?? '0.0';

    final totalReviews =
        _farmer['totalReviews']?.toString() ?? '0';

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(storeName),
            Expanded(
              child: _isLoading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: primaryGreen,
                      ),
                    )
                  : RefreshIndicator(
                      color: primaryGreen,
                      onRefresh: _loadKandang,
                      child: ListView(
                        padding: const EdgeInsets.only(bottom: 24),
                        children: [
                          _buildProfile(
                            storeName,
                            rating,
                            totalReviews,
                          ),
                          if (_usingMockData)
                            _buildMockNotice(),
                          _buildFilterSection(),
                          _buildProductSection(),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: OutlinedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ChatPage(),
                ),
              );
            },
            icon: Icon(
              Icons.chat_bubble_outline,
              color: primaryGreen,
            ),
            label: Text(
              'Chat Penjual',
              style: TextStyle(
                color: primaryGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              side: BorderSide(color: primaryGreen),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(String title) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IconButton(
            onPressed: _loadKandang,
            icon: Icon(
              Icons.refresh,
              color: primaryGreen,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfile(
    String storeName,
    String rating,
    String totalReviews,
  ) {
    final description =
        _farmer['description']?.toString() ??
        'Informasi peternakan dan koleksi hewan ternak.';

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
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
              CircleAvatar(
                radius: 30,
                backgroundColor: lightGreen,
                child: Icon(
                  Icons.agriculture,
                  color: primaryGreen,
                  size: 32,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      storeName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: 15,
                          color: Colors.amber.shade700,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '$rating ($totalReviews ulasan)',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 28),
          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black87,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _buildStat(
                _livestock.length.toString(),
                'Total Ternak',
              ),
              _buildStat(
                _livestock
                    .where((e) =>
                        (e['type'] ?? '')
                            .toString()
                            .toLowerCase()
                            .contains('sapi'))
                    .length
                    .toString(),
                'Sapi',
              ),
              _buildStat(
                _livestock
                    .where((e) {
                      final type = (e['type'] ?? '')
                          .toString()
                          .toLowerCase();

                      return type.contains('kambing') ||
                          type.contains('domba');
                    })
                    .length
                    .toString(),
                'Kambing & Domba',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: primaryGreen,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMockNotice() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            color: Colors.orange.shade800,
            size: 20,
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Menampilkan data contoh. Data backend belum berhasil dimuat.',
              style: TextStyle(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection() {
    final filters = [
      'Semua',
      'Sapi',
      'Kambing & Domba',
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Koleksi Ternak',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(filters.length, (index) {
                final selected = _selectedFilterIndex == index;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedFilterIndex = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? primaryGreen
                          : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selected
                            ? primaryGreen
                            : Colors.grey.shade300,
                      ),
                    ),
                    child: Text(
                      filters[index],
                      style: TextStyle(
                        color: selected
                            ? Colors.white
                            : Colors.black87,
                        fontSize: 12,
                        fontWeight: selected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductSection() {
    final products = _filteredLivestock;

    if (products.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 48,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 12),
            const Text(
              'Belum ada ternak pada kategori ini.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: products.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.68,
        ),
        itemBuilder: (context, index) {
          return _buildProductCard(products[index]);
        },
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> item) {
    final title = item['title']?.toString() ?? 'Ternak';
    final price = _formatPrice(item['price'] ?? 0);
    final weight = item['weightKg'] ?? 0;
    final imageUrl = _resolveImage(item['images']);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: Stack(
              fit: StackFit.expand,
              children: [
                imageUrl.isNotEmpty
                    ? Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            _imagePlaceholder(),
                      )
                    : _imagePlaceholder(),
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '$weight kg',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    price,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: primaryGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item['breed']?.toString() ?? '',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 11,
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
      color: lightGreen,
      child: Icon(
        Icons.pets,
        color: primaryGreen,
        size: 40,
      ),
    );
  }
}
