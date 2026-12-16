import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:frontend_capston/core/api_config.dart';
import 'package:frontend_capston/features/marketplace/presentation/pages/detail_hewan_page.dart';

const Color primaryGreen = Color(0xFF006B3F);
const Color darkGreen = Color(0xFF0F4C2C);
const Color pageBackground = Color(0xFFF8F9FA);

/// false = mengambil katalog dari backend.
/// Jika API gagal, aplikasi otomatis menggunakan data mock.
class CatalogConfig {
  static const bool useMockData = false;
}

/// Mengubah URL relatif dari backend menjadi URL lengkap.
String resolveImageUrl(String? path) {
  if (path == null || path.trim().isEmpty) {
    return '';
  }

  final imagePath = path.trim();

  // Jika URL sudah lengkap, gunakan langsung.
  if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
    return imagePath;
  }

  final baseUrl = ApiConfig.baseUrl.replaceAll(RegExp(r'/+$'), '');
  final cleanPath = imagePath.replaceFirst(RegExp(r'^/+'), '');

  return '$baseUrl/$cleanPath';
}

class Livestock {
  final int id;
  final String name;
  final String type;
  final String breed;
  final String imageUrl;
  final double weight;
  final double age;
  final String seller;
  final String city;
  final int price;
  final String status;

  const Livestock({
    required this.id,
    required this.name,
    required this.type,
    required this.breed,
    required this.imageUrl,
    required this.weight,
    required this.age,
    required this.seller,
    required this.city,
    required this.price,
    required this.status,
  });

  /// Mengubah JSON respons API menjadi model Livestock.
  factory Livestock.fromJson(Map<String, dynamic> json) {
    final sellerData = json['seller'] is Map
        ? Map<String, dynamic>.from(json['seller'])
        : <String, dynamic>{};

    final images = json['images'] is List
        ? List<Map<String, dynamic>>.from(
            (json['images'] as List).whereType<Map>().map(
              (item) => Map<String, dynamic>.from(item),
            ),
          )
        : <Map<String, dynamic>>[];

    // Urutkan foto berdasarkan properti order dari backend.
    images.sort((a, b) => _toInt(a['order']).compareTo(_toInt(b['order'])));

    final imagePath = images.isNotEmpty
        ? images.first['url']?.toString()
        : null;

    debugPrint('ID TERNAK: ${json['id']}');
    debugPrint('PATH GAMBAR: $imagePath');
    debugPrint('URL GAMBAR: ${resolveImageUrl(imagePath)}');

    final ageMonths = json['ageMonths'];
    final ageYears = ageMonths == null ? 0.0 : _toDouble(ageMonths) / 12;

    return Livestock(
      id: _toInt(json['id']),
      name: json['title']?.toString() ?? 'Ternak tanpa nama',
      type: _capitalize(json['type']?.toString() ?? 'Lainnya'),
      breed: json['breed']?.toString() ?? '-',
      imageUrl: resolveImageUrl(imagePath),
      weight: _toDouble(json['weightKg']),
      age: ageYears,
      seller: sellerData['storeName']?.toString() ?? 'Peternak',
      city: json['location']?.toString() ?? '-',
      price: _toInt(json['price']),
      status: _formatStatus(json['status']?.toString()),
    );
  }

  static int _toInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.round();
    return double.tryParse(value.toString())?.round() ?? 0;
  }

  static double _toDouble(dynamic value) {
    if (value == null) return 0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0;
  }

  static String _capitalize(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1).toLowerCase();
  }

  static String _formatStatus(String? value) {
    switch (value?.toLowerCase()) {
      case 'available':
        return 'Tersedia';
      case 'sold':
        return 'Terjual';
      case 'reserved':
        return 'Dipesan';
      default:
        return value ?? 'Tersedia';
    }
  }
}

class MarketPrice {
  final String type;
  final int averagePrice;
  final int highestPrice;
  final double changePercent;

  const MarketPrice({
    required this.type,
    required this.averagePrice,
    required this.highestPrice,
    required this.changePercent,
  });
}

/// Data demo untuk preview jika backend belum bisa diakses.
class CatalogMockData {
  static const marketPrices = <MarketPrice>[
    MarketPrice(
      type: 'Sapi',
      averagePrice: 65000,
      highestPrice: 75000,
      changePercent: 2.4,
    ),
    MarketPrice(
      type: 'Kambing',
      averagePrice: 95000,
      highestPrice: 110000,
      changePercent: 1.8,
    ),
    MarketPrice(
      type: 'Domba',
      averagePrice: 90000,
      highestPrice: 105000,
      changePercent: 1.2,
    ),
    MarketPrice(
      type: 'Kerbau',
      averagePrice: 58000,
      highestPrice: 68000,
      changePercent: -0.5,
    ),
  ];

  static const cities = <String>[
    'Kabupaten Pemalang',
    'Kabupaten Tegal',
    'Kota Tegal',
    'Kabupaten Brebes',
    'Kabupaten Pekalongan',
    'Kota Pekalongan',
    'Kabupaten Batang',
    'Kabupaten Kendal',
    'Kabupaten Semarang',
    'Kota Semarang',
    'Kabupaten Demak',
    'Kabupaten Jepara',
    'Kabupaten Kudus',
    'Kabupaten Pati',
    'Kabupaten Rembang',
    'Kabupaten Blora',
    'Kabupaten Grobogan',
    'Kabupaten Boyolali',
    'Kabupaten Klaten',
    'Kabupaten Sukoharjo',
    'Kota Surakarta',
    'Kabupaten Wonogiri',
    'Kabupaten Karanganyar',
    'Kabupaten Sragen',
    'Kabupaten Magelang',
    'Kota Magelang',
    'Kabupaten Temanggung',
    'Kabupaten Wonosobo',
    'Kabupaten Purworejo',
    'Kabupaten Kebumen',
    'Kabupaten Banyumas',
    'Kabupaten Cilacap',
    'Kabupaten Purbalingga',
    'Kabupaten Banjarnegara',
    'Kabupaten Bogor',
    'Kota Bogor',
    'Kabupaten Bandung',
    'Kota Bandung',
    'Kabupaten Garut',
    'Kabupaten Cirebon',
    'Kota Cirebon',
    'Kota Depok',
    'Kota Bekasi',
    'Kabupaten Bekasi',
    'Jakarta Selatan',
    'Jakarta Timur',
    'Jakarta Barat',
    'Jakarta Utara',
    'Jakarta Pusat',
    'Kota Tangerang',
    'Kota Tangerang Selatan',
    'Yogyakarta',
    'Surabaya',
    'Malang',
    'Serang',
    'Cilegon',
    'Denpasar',
    'Mataram',
    'Makassar',
    'Medan',
    'Palembang',
    'Padang',
    'Banjarmasin',
  ];

  static const livestock = <Livestock>[
    Livestock(
      id: 1,
      name: 'Sapi Limousin Super Grade A',
      type: 'Sapi',
      breed: 'Limousin',
      imageUrl: 'https://images.unsplash.com/photo-1570042225831-d98fa7577f1e?q=80&w=900&auto=format&fit=crop',
      weight: 420,
      age: 2.5,
      seller: 'Peternak Berkah Farm',
      city: 'Bogor',
      price: 28500000,
      status: 'Siap Qurban',
    ),
    Livestock(
      id: 2,
      name: 'Domba Garut Tanduk Mewah',
      type: 'Domba',
      breed: 'Garut',
      imageUrl: 'https://images.unsplash.com/photo-1484557985045-edf25e08da73?q=80&w=900&auto=format&fit=crop',
      weight: 45,
      age: 1.8,
      seller: 'Sentra Domba Priangan',
      city: 'Garut',
      price: 4200000,
      status: 'Bisa Rawat Ternak',
    ),
    Livestock(
      id: 3,
      name: 'Kambing Boer Pedaging',
      type: 'Kambing',
      breed: 'Boer',
      imageUrl: 'https://images.unsplash.com/photo-1524024973431-2ad916746881?q=80&w=900&auto=format&fit=crop',
      weight: 55,
      age: 2.0,
      seller: 'Berkah Jaya Ternak',
      city: 'Bekasi',
      price: 3850000,
      status: 'Estimasi ML Sesuai Pasar',
    ),
    Livestock(
      id: 4,
      name: 'Kerbau Sumbawa Jantan',
      type: 'Kerbau',
      breed: 'Sumbawa',
      imageUrl: 'https://images.unsplash.com/photo-1546445317-29f4545e9d53?q=80&w=900&auto=format&fit=crop',
      weight: 380,
      age: 3.0,
      seller: 'Peternakan Nusantara',
      city: 'Tangerang',
      price: 24000000,
      status: 'Siap Qurban',
    ),
    Livestock(
      id: 5,
      name: 'Sapi Simmental Pilihan',
      type: 'Sapi',
      breed: 'Simmental',
      imageUrl: 'https://images.unsplash.com/photo-1516467508483-a7212fahrer?auto=format&fit=crop&w=900&q=80',
      weight: 390,
      age: 2.3,
      seller: 'Maju Ternak',
      city: 'Semarang',
      price: 26500000,
      status: 'Siap Qurban',
    ),
    Livestock(
      id: 6,
      name: 'Kambing Etawa Jantan',
      type: 'Kambing',
      breed: 'Etawa',
      imageUrl: 'https://images.unsplash.com/photo-1524024973431-2ad916746881?q=80&w=900&auto=format&fit=crop',
      weight: 62,
      age: 2.1,
      seller: 'Sumber Rejeki Farm',
      city: 'Tegal',
      price: 4500000,
      status: 'Siap Qurban',
    ),
  ];
}

class CatalogPage extends StatefulWidget {
  final String initialType;

  const CatalogPage({super.key, this.initialType = 'Semua'});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();

  List<Livestock> _livestock = CatalogConfig.useMockData
      ? CatalogMockData.livestock
      : [];

  bool _isLoading = false;
  bool _usingMockFallback = CatalogConfig.useMockData;
  String? _loadError;

  String _selectedType = 'Semua';

  String _selectedWeight = 'Semua Bobot';
  String? _selectedCity;
  String? _selectedBreed;
  String _sortBy = 'Rekomendasi';

  double _minPrice = 0;
  double _maxPrice = 50000000;
  double _minAge = 0;
  double _maxAge = 10;

  final List<String> _types = const [
    'Semua',
    'Kambing',
    'Domba',
    'Sapi',
    'Kerbau',
  ];

  final List<String> _weightOptions = const [
    'Semua Bobot',
    '< 50 kg',
    '50–100 kg',
    '100–200 kg',
    '200–400 kg',
    '> 400 kg',
  ];

  @override
  void initState() {
    super.initState();

    const availableTypes = ['Semua', 'Kambing', 'Domba', 'Sapi', 'Kerbau'];

    // Mengatur filter berdasarkan kategori dari HomePage.
    _selectedType = availableTypes.contains(widget.initialType)
        ? widget.initialType
        : 'Semua';

    // Mengambil data ternak dari backend.
    _loadLivestock();
  }

  /// Mengambil data katalog dari backend.
  Future<void> _loadLivestock() async {
    if (CatalogConfig.useMockData) {
      setState(() {
        _livestock = CatalogMockData.livestock;
        _usingMockFallback = true;
        _isLoading = false;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _loadError = null;
    });

    try {
      final url = Uri.parse('${ApiConfig.baseUrl}/livestock');

      final response = await http
          .get(url, headers: const {'Accept': 'application/json'})
          .timeout(const Duration(seconds: 20));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception('Gagal mengambil katalog. HTTP ${response.statusCode}');
      }

      final decoded = jsonDecode(response.body);

      if (decoded is! Map<String, dynamic>) {
        throw Exception('Format respons katalog tidak valid.');
      }

      if (decoded['success'] != true) {
        throw Exception(
          decoded['message']?.toString() ?? 'Gagal mengambil katalog.',
        );
      }

      final data = decoded['data'];

      if (data is! List) {
        throw Exception('Data katalog tidak ditemukan dalam respons API.');
      }

      final loadedItems = data
          .whereType<Map>()
          .map((item) => Livestock.fromJson(Map<String, dynamic>.from(item)))
          .toList();

      if (!mounted) return;

      setState(() {
        _livestock = loadedItems;
        _usingMockFallback = false;
        _isLoading = false;
        _loadError = null;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _livestock = CatalogMockData.livestock;
        _usingMockFallback = true;
        _isLoading = false;
        _loadError = error.toString();
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  List<Livestock> get _filteredLivestock {
    Iterable<Livestock> result = _livestock;

    if (_selectedType != 'Semua') {
      result = result.where((item) => item.type == _selectedType);
    }

    if (_selectedCity != null) {
      result = result.where(
        (item) => item.city.toLowerCase() == _selectedCity!.toLowerCase(),
      );
    }

    if (_selectedBreed != null) {
      result = result.where((item) => item.breed == _selectedBreed);
    }

    result = result.where((item) {
      final query = _searchController.text.trim().toLowerCase();

      final matchesSearch =
          query.isEmpty ||
          item.name.toLowerCase().contains(query) ||
          item.breed.toLowerCase().contains(query) ||
          item.seller.toLowerCase().contains(query) ||
          item.city.toLowerCase().contains(query) ||
          item.type.toLowerCase().contains(query);

      // Bobot 0 berarti data bobot belum tersedia dari backend.
      // Data tersebut tidak dikeluarkan hanya karena filter bobot.
      var matchesWeight = true;

      if (item.weight > 0) {
        switch (_selectedWeight) {
          case '< 50 kg':
            matchesWeight = item.weight < 50;
            break;
          case '50–100 kg':
            matchesWeight = item.weight >= 50 && item.weight <= 100;
            break;
          case '100–200 kg':
            matchesWeight = item.weight > 100 && item.weight <= 200;
            break;
          case '200–400 kg':
            matchesWeight = item.weight > 200 && item.weight <= 400;
            break;
          case '> 400 kg':
            matchesWeight = item.weight > 400;
            break;
        }
      }

      final matchesAge =
          item.age == 0 || (item.age >= _minAge && item.age <= _maxAge);

      return matchesSearch &&
          matchesWeight &&
          matchesAge &&
          item.price >= _minPrice &&
          item.price <= _maxPrice;
    });

    final items = result.toList();

    if (_sortBy == 'Harga Terendah') {
      items.sort((a, b) => a.price.compareTo(b.price));
    } else if (_sortBy == 'Harga Tertinggi') {
      items.sort((a, b) => b.price.compareTo(a.price));
    } else if (_sortBy == 'Bobot Terbesar') {
      items.sort((a, b) => b.weight.compareTo(a.weight));
    }

    return items;
  }

  @override
  Widget build(BuildContext context) {
    final products = _filteredLivestock;

    return Scaffold(
      backgroundColor: pageBackground,
      appBar: AppBar(
        backgroundColor: pageBackground,
        elevation: 0,
        titleSpacing: 16,
        title: Row(
          children: [
            Expanded(
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  style: const TextStyle(fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Cari hewan, ras, atau peternak...',
                    hintStyle: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Colors.grey,
                      size: 20,
                    ),
                    suffixIcon: _searchController.text.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.close, size: 18),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                          ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: _openFilterSheet,
              child: Container(
                height: 44,
                width: 44,
                decoration: const BoxDecoration(
                  color: primaryGreen,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.tune, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
      body: RefreshIndicator(
        color: primaryGreen,
        onRefresh: _loadLivestock,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTypeChips(),

              if (_isLoading)
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
                  child: LinearProgressIndicator(
                    color: primaryGreen,
                    minHeight: 3,
                  ),
                ),

              if (_loadError != null && _usingMockFallback)
                _buildFallbackNotice(),

              const SizedBox(height: 16),
              _buildMarketPriceSection(),
              const SizedBox(height: 18),
              _buildLocationAndWeightFilters(),
              const SizedBox(height: 20),
              _buildCatalogHeader(products.length),
              const SizedBox(height: 12),

              if (products.isEmpty)
                _buildEmptyState()
              else
                ...products.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _buildProductCard(item),
                  ),
                ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFallbackNotice() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3CD),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: Color(0xFF9B650B), size: 20),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              'Backend belum dapat diakses. Saat ini menampilkan data demo.',
              style: TextStyle(color: Colors.brown.shade800, fontSize: 11),
            ),
          ),
          IconButton(
            tooltip: 'Coba lagi',
            onPressed: _loadLivestock,
            icon: const Icon(Icons.refresh, size: 19),
            color: primaryGreen,
          ),
        ],
      ),
    );
  }

  Widget _buildTypeChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: List.generate(_types.length, (index) {
          final label = _types[index];
          final selected = _selectedType == label;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedType = label;
                _selectedBreed = null;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              decoration: BoxDecoration(
                color: selected ? primaryGreen : Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: selected ? primaryGreen : Colors.grey.shade300,
                ),
              ),
              child: Text(
                label,
                style: TextStyle(
                  color: selected ? Colors.white : Colors.black87,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 12,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildMarketPriceSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: darkGreen,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.show_chart, color: Color(0xFFFFC46B), size: 19),
              const SizedBox(width: 7),
              const Expanded(
                child: Text(
                  'Indeks Harga Pasar Ternak',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.orange.shade700,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: const Text(
                  'DEMO',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          const Text(
            'Ringkasan harga per kilogram berdasarkan data pasar.',
            style: TextStyle(color: Colors.white70, fontSize: 10),
          ),
          const SizedBox(height: 12),
          ...CatalogMockData.marketPrices.map(_buildMarketPriceRow),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TrendHargaPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9B650B),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Cek Detail & Tren Harga',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                  SizedBox(width: 7),
                  Icon(Icons.arrow_forward, size: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMarketPriceRow(MarketPrice item) {
    final positive = item.changePercent >= 0;

    final icon = item.type == 'Sapi'
        ? Icons.pets
        : item.type == 'Kambing'
        ? Icons.cruelty_free
        : item.type == 'Domba'
        ? Icons.grass
        : Icons.agriculture;

    return Container(
      margin: const EdgeInsets.only(bottom: 7),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 19),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.type,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                Text(
                  'Tertinggi ${_formatRupiah(item.highestPrice)}/kg',
                  style: const TextStyle(color: Colors.white70, fontSize: 9),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${_formatRupiah(item.averagePrice)}/kg',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              Text(
                '${positive ? '+' : ''}${item.changePercent.toStringAsFixed(1)}%',
                style: TextStyle(
                  color: positive
                      ? const Color(0xFF9BE7A5)
                      : const Color(0xFFFFA5A5),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLocationAndWeightFilters() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(child: _buildCityAutocomplete()),
          const SizedBox(width: 9),
          Expanded(child: _buildWeightDropdown()),
        ],
      ),
    );
  }

  Widget _buildCityAutocomplete() {
    // Gabungkan daftar kota demo dengan lokasi yang datang dari API.
    final availableCities = <String>{
      ...CatalogMockData.cities,
      ..._livestock.map((item) => item.city).where((city) => city != '-'),
    }.toList();

    return Autocomplete<String>(
      optionsBuilder: (value) {
        final query = value.text.trim().toLowerCase();

        if (query.isEmpty) {
          return const Iterable<String>.empty();
        }

        return availableCities
            .where((city) => city.toLowerCase().contains(query))
            .take(8);
      },
      displayStringForOption: (option) => option,
      onSelected: (city) {
        setState(() {
          _selectedCity = city;
          _cityController.text = city;
        });
      },
      fieldViewBuilder: (context, controller, focusNode, onSubmitted) {
        if (_selectedCity != null && controller.text.isEmpty) {
          controller.text = _selectedCity!;
        }

        return Container(
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFC8F5D2),
            borderRadius: BorderRadius.circular(9),
          ),
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            onChanged: (value) {
              setState(() {
                _selectedCity = null;
                _cityController.text = value;
              });
            },
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              prefixIcon: const Icon(
                Icons.location_on_outlined,
                size: 17,
                color: primaryGreen,
              ),
              hintText: 'Ketik kota/kabupaten...',
              hintStyle: const TextStyle(fontSize: 11, color: Colors.black54),
              suffixIcon: controller.text.isNotEmpty
                  ? IconButton(
                      padding: EdgeInsets.zero,
                      icon: const Icon(Icons.close, size: 15),
                      onPressed: () {
                        controller.clear();
                        setState(() {
                          _selectedCity = null;
                          _cityController.clear();
                        });
                      },
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        );
      },
      optionsViewBuilder: (context, onSelected, options) {
        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 5,
            borderRadius: BorderRadius.circular(10),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 220, maxWidth: 260),
              child: ListView(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                children: options
                    .map(
                      (city) => ListTile(
                        dense: true,
                        leading: const Icon(
                          Icons.location_city,
                          size: 17,
                          color: primaryGreen,
                        ),
                        title: Text(city, style: const TextStyle(fontSize: 12)),
                        onTap: () => onSelected(city),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildWeightDropdown() {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFC8F5D2),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        children: [
          const Icon(Icons.scale_outlined, size: 17, color: primaryGreen),
          const SizedBox(width: 5),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedWeight,
                isExpanded: true,
                icon: const Icon(Icons.keyboard_arrow_down, size: 17),
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
                items: _weightOptions
                    .map(
                      (item) => DropdownMenuItem(
                        value: item,
                        child: Text(item, overflow: TextOverflow.ellipsis),
                      ),
                    )
                    .toList(),
                onChanged: (value) =>
                    setState(() => _selectedWeight = value ?? 'Semua Bobot'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCatalogHeader(int count) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Katalog Hewan Qurban',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                Text(
                  '$count hewan ditemukan',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 10),
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            initialValue: _sortBy,
            onSelected: (value) => setState(() => _sortBy = value),
            child: Row(
              children: [
                Text(
                  _sortBy,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Icon(Icons.swap_vert, size: 17),
              ],
            ),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'Rekomendasi', child: Text('Rekomendasi')),
              PopupMenuItem(
                value: 'Harga Terendah',
                child: Text('Harga Terendah'),
              ),
              PopupMenuItem(
                value: 'Harga Tertinggi',
                child: Text('Harga Tertinggi'),
              ),
              PopupMenuItem(
                value: 'Bobot Terbesar',
                child: Text('Bobot Terbesar'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(Livestock item) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 190,
                  child: item.imageUrl.isEmpty
                      ? _imagePlaceholder()
                      : Image.network(
                          item.imageUrl,
                          width: double.infinity,
                          height: 190,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;

                            return Container(
                              color: Colors.grey.shade200,
                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: primaryGreen,
                                  strokeWidth: 2,
                                ),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            debugPrint('GAGAL MEMUAT GAMBAR');
                            debugPrint('URL: ${item.imageUrl}');
                            debugPrint('ERROR: $error');

                            return _imagePlaceholder();
                          },
                        ),
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: darkGreen,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    item.status,
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.favorite_border,
                    size: 18,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${item.type.toUpperCase()} • ${item.breed.toUpperCase()}',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                Text(
                  item.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildSpecBox(
                        'Bobot Riil',
                        item.weight > 0
                            ? '${item.weight.toStringAsFixed(0)} kg'
                            : '-',
                      ),
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      child: _buildSpecBox(
                        'Usia',
                        item.age > 0
                            ? '${item.age.toStringAsFixed(1)} tahun'
                            : '-',
                      ),
                    ),
                    const SizedBox(width: 7),
                    Expanded(child: _buildSpecBox('Jenis', item.type)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      Icons.storefront_outlined,
                      size: 14,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        item.seller,
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 10,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      item.city,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
                const Divider(height: 23),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'HARGA AKAD NETTO',
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          _formatRupiah(item.price),
                          style: const TextStyle(
                            color: primaryGreen,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 36,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  DetailProdukPage(livestockId: item.id),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryGreen,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Lihat Detail >',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      height: 190,
      width: double.infinity,
      color: Colors.grey.shade200,
      child: const Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          size: 40,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _buildSpecBox(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 3),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 9),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(28),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(Icons.search_off, size: 42, color: Colors.grey.shade400),
          const SizedBox(height: 10),
          const Text(
            'Hewan tidak ditemukan',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            'Coba ubah kata kunci atau filter pencarian.',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _searchController.clear();
                _selectedType = 'Semua';
                _selectedCity = null;
                _cityController.clear();
                _selectedWeight = 'Semua Bobot';
                _selectedBreed = null;
                _minPrice = 0;
                _maxPrice = 50000000;
                _minAge = 0;
                _maxAge = 10;
              });
            },
            child: const Text('Reset filter'),
          ),
        ],
      ),
    );
  }

  void _openFilterSheet() {
    String type = _selectedType;
    String? breed = _selectedBreed;
    double minPrice = _minPrice;
    double maxPrice = _maxPrice;
    double minAge = _minAge;
    double maxAge = _maxAge;

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Tutup filter',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 280),
      pageBuilder: (dialogContext, animation, secondaryAnimation) {
        return SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: Material(
              color: Colors.transparent,
              child: StatefulBuilder(
                builder: (context, setSheetState) {
                  final breeds = type == 'Semua'
                      ? _livestock
                            .map((e) => e.breed)
                            .where((e) => e != '-')
                            .toSet()
                            .toList()
                      : _livestock
                            .where((e) => e.type == type)
                            .map((e) => e.breed)
                            .where((e) => e != '-')
                            .toSet()
                            .toList();

                  return Container(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      12,
                      20,
                      MediaQuery.of(context).viewInsets.bottom + 22,
                    ),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(24),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Center(
                            child: Container(
                              width: 42,
                              height: 4,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'Filter Detail Ternak',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () => Navigator.pop(context),
                                icon: const Icon(Icons.close),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Jenis hewan',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _types.map((value) {
                              final selected = type == value;

                              return ChoiceChip(
                                label: Text(value),
                                selected: selected,
                                selectedColor: const Color(0xFFD7F1DF),
                                onSelected: (_) {
                                  setSheetState(() {
                                    type = value;
                                    breed = null;
                                  });
                                },
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 17),
                          const Text(
                            'Ras ternak',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 7),
                          DropdownButtonFormField<String>(
                            initialValue: breeds.contains(breed) ? breed : null,
                            isExpanded: true,
                            decoration: InputDecoration(
                              hintText: 'Semua ras',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                            ),
                            items: breeds
                                .map(
                                  (value) => DropdownMenuItem(
                                    value: value,
                                    child: Text(value),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              setSheetState(() => breed = value);
                            },
                          ),
                          const SizedBox(height: 17),
                          const Text(
                            'Rentang harga',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          RangeSlider(
                            values: RangeValues(minPrice, maxPrice),
                            min: 0,
                            max: 50000000,
                            divisions: 100,
                            activeColor: primaryGreen,
                            labels: RangeLabels(
                              _formatRupiah(minPrice.toInt()),
                              _formatRupiah(maxPrice.toInt()),
                            ),
                            onChanged: (value) {
                              setSheetState(() {
                                minPrice = value.start;
                                maxPrice = value.end;
                              });
                            },
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'Rentang usia (tahun)',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          RangeSlider(
                            values: RangeValues(minAge, maxAge),
                            min: 0,
                            max: 10,
                            divisions: 20,
                            activeColor: primaryGreen,
                            labels: RangeLabels(
                              minAge.toStringAsFixed(1),
                              maxAge.toStringAsFixed(1),
                            ),
                            onChanged: (value) {
                              setSheetState(() {
                                minAge = value.start;
                                maxAge = value.end;
                              });
                            },
                          ),
                          const SizedBox(height: 15),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () {
                                    setSheetState(() {
                                      type = 'Semua';
                                      breed = null;
                                      minPrice = 0;
                                      maxPrice = 50000000;
                                      minAge = 0;
                                      maxAge = 10;
                                    });
                                  },
                                  child: const Text('Reset'),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      _selectedType = type;
                                      _selectedBreed = breed;
                                      _minPrice = minPrice;
                                      _maxPrice = maxPrice;
                                      _minAge = minAge;
                                      _maxAge = maxAge;
                                    });

                                    Navigator.pop(context);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: primaryGreen,
                                    foregroundColor: Colors.white,
                                  ),
                                  child: const Text('Terapkan Filter'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );

        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, -1),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        );
      },
    );
  }

  String _formatRupiah(int value) {
    final digits = value.toString();
    final buffer = StringBuffer();

    for (int i = 0; i < digits.length; i++) {
      buffer.write(digits[i]);
      final remaining = digits.length - i - 1;

      if (remaining > 0 && remaining % 3 == 0) {
        buffer.write('.');
      }
    }

    return 'Rp ${buffer.toString()}';
  }
}

/// Halaman preview tren harga.
/// Data historis masih berupa simulasi lokal.
class TrendHargaPage extends StatefulWidget {
  const TrendHargaPage({super.key});

  @override
  State<TrendHargaPage> createState() => _TrendHargaPageState();
}

class _TrendHargaPageState extends State<TrendHargaPage> {
  String _selectedType = 'Sapi';
  String _period = '7 Hari';

  final Map<String, List<double>> _history = const {
    'Sapi': [61000, 62000, 61500, 63500, 64000, 63000, 65000],
    'Kambing': [90000, 92000, 91000, 93000, 94000, 92500, 95000],
    'Domba': [87000, 88000, 88500, 89500, 89000, 90000, 90000],
    'Kerbau': [59000, 58500, 58000, 57500, 59000, 58500, 58000],
  };

  @override
  Widget build(BuildContext context) {
    final values = _history[_selectedType]!;

    return Scaffold(
      backgroundColor: pageBackground,
      appBar: AppBar(
        title: const Text(
          'Tren Harga Ternak',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        backgroundColor: pageBackground,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: darkGreen,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Tren Harga Pasar',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Chip(
                      label: Text(
                        'DEMO DATA',
                        style: TextStyle(fontSize: 9, color: Colors.white),
                      ),
                      backgroundColor: Color(0xFF9B650B),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 7,
                  children: ['Sapi', 'Kambing', 'Domba', 'Kerbau']
                      .map(
                        (type) => ChoiceChip(
                          label: Text(
                            type,
                            style: TextStyle(
                              fontSize: 11,
                              color: _selectedType == type
                                  ? Colors.white
                                  : Colors.black87,
                            ),
                          ),
                          selected: _selectedType == type,
                          selectedColor: primaryGreen,
                          onSelected: (_) {
                            setState(() => _selectedType = type);
                          },
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 15),
                Text(
                  '${_formatPrice(values.last.round())}/kg',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Harga rata-rata simulasi saat ini',
                  style: TextStyle(color: Colors.white70, fontSize: 11),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 170,
                  width: double.infinity,
                  child: CustomPaint(painter: _TrendChartPainter(values)),
                ),
                const SizedBox(height: 10),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Hari 1',
                      style: TextStyle(color: Colors.white70, fontSize: 10),
                    ),
                    Text(
                      'Hari 7',
                      style: TextStyle(color: Colors.white70, fontSize: 10),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Periode data',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: ['7 Hari', '30 Hari', '90 Hari', '1 Tahun']
                .map(
                  (period) => ChoiceChip(
                    label: Text(period),
                    selected: _period == period,
                    selectedColor: const Color(0xFFD7F1DF),
                    onSelected: (_) {
                      setState(() => _period = period);
                    },
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ringkasan harga',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 13),
                _summaryRow(
                  'Harga tertinggi',
                  _formatPrice(values.reduce((a, b) => a > b ? a : b).round()),
                ),
                _summaryRow(
                  'Harga terendah',
                  _formatPrice(values.reduce((a, b) => a < b ? a : b).round()),
                ),
                _summaryRow(
                  'Harga rata-rata',
                  _formatPrice(
                    (values.reduce((a, b) => a + b) / values.length).round(),
                  ),
                ),
                _summaryRow('Periode dipilih', _period),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Catatan: seluruh angka pada halaman ini merupakan data simulasi untuk preview frontend, bukan acuan transaksi.',
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 10,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
          ),
        ],
      ),
    );
  }

  String _formatPrice(int value) {
    final text = value.toString();
    final buffer = StringBuffer();

    for (int i = 0; i < text.length; i++) {
      buffer.write(text[i]);
      final remaining = text.length - i - 1;

      if (remaining > 0 && remaining % 3 == 0) {
        buffer.write('.');
      }
    }

    return 'Rp ${buffer.toString()}';
  }
}

class _TrendChartPainter extends CustomPainter {
  final List<double> values;

  _TrendChartPainter(this.values);

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;

    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.15)
      ..strokeWidth = 1;

    for (int i = 0; i < 4; i++) {
      final y = size.height * i / 3;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final minValue = values.reduce((a, b) => a < b ? a : b);
    final maxValue = values.reduce((a, b) => a > b ? a : b);
    final range = (maxValue - minValue).abs() < 1 ? 1 : maxValue - minValue;

    final points = <Offset>[];

    for (int i = 0; i < values.length; i++) {
      final x = size.width * i / (values.length - 1);
      final y =
          size.height -
          ((values[i] - minValue) / range * (size.height - 20)) -
          10;

      points.add(Offset(x, y));
    }

    final linePaint = Paint()
      ..color = const Color(0xFF9BE7A5)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()..moveTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }

    canvas.drawPath(path, linePaint);

    final dotPaint = Paint()..color = Colors.white;

    for (final point in points) {
      canvas.drawCircle(point, 4, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _TrendChartPainter oldDelegate) {
    return oldDelegate.values != values;
  }
}
