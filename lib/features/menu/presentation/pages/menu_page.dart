
import 'package:flutter/material.dart';

import 'package:frontend_capston/core/auth_guard.dart';
import 'package:frontend_capston/features/marketplace/presentation/pages/catalog_page.dart';
import 'package:frontend_capston/features/information/presentation/pages/edukasi_page.dart';
import 'package:frontend_capston/features/information/presentation/pages/kalender_page.dart';
import 'package:frontend_capston/features/services/presentation/pages/kemitraan_page.dart';
import 'package:frontend_capston/features/pages/qurvest_page.dart';
import 'package:frontend_capston/features/pages/tabungan_page.dart';
import 'package:frontend_capston/features/information/presentation/pages/trendharga_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final TextEditingController _searchController = TextEditingController();

  static const Color pageBg = Color(0xFFFAF8FF);
  static const Color darkGreen = Color(0xFF004D2B);
  static const Color textDark = Color(0xFF172238);
  static const Color textMuted = Color(0xFF59635F);
  static const Color orange = Color(0xFFFFA51E);

  String _searchQuery = '';
  String? _expandedFeature;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // =====================================================
  // DAFTAR SEMUA FITUR
  // =====================================================

  List<ExpandableFeatureCard> _transactionFeatures() {
    return [
      ExpandableFeatureCard(
        icon: Icons.dns_outlined,
        title: 'Katalog Hewan',
        subtitle: 'Temukan pilihan hewan ternak sehat dan sesuai',
        popular: true,
        longDescription:
            'Jelajahi berbagai pilihan sapi, kambing, dan domba berkualitas unggul dari peternak terpercaya. Dilengkapi dengan detail bobot, usia, serta jaminan 100% sehat dan layak kurban.',
        onButtonPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CatalogPage(),
            ),
          );
        },
      ),
    ];
  }

  List<ExpandableFeatureCard> _serviceFeatures() {
    return [
      ExpandableFeatureCard(
        icon: Icons.account_balance_wallet_outlined,
        title: 'Tabungan Qurban',
        subtitle: 'Rencanakan & cicil kurban',
        popular: true,
        longDescription:
            'Tabung dana kurban secara bertahap setiap bulan sesuai kemampuan Anda. Pembayaran terencana agar ibadah kurban terasa ringan tanpa beban di akhir.',
        onButtonPressed: () async {
          final allowed = await AuthGuard.requireLogin(context);

          if (!allowed || !mounted) return;

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TabunganPage(),
            ),
          );
        },
      ),
      ExpandableFeatureCard(
        icon: Icons.pets_outlined,
        title: 'Sapi Berkelompok',
        subtitle: 'Patungan sapi lebih ringan',
        popular: false,
        longDescription:
            'Solusi cerdas berkurban sapi dengan biaya lebih terjangkau. Gabung bersama 2 - 7 sohibul kurban lainnya untuk mendapatkan sapi kualitas premium.',
      ),
      ExpandableFeatureCard(
        icon: Icons.trending_up,
        title: 'Qurvest',
        subtitle: 'Investasi anakan, panen untungnya',
        popular: false,
        longDescription:
            'Beli bibit ternak sekarang dan biarkan mitra kami merawatnya. Saat panen, pilih untuk mengambil hewan dewasa atau cairkan dalam bentuk bagi hasil penjualan.',
        onButtonPressed: () async {
          final allowed = await AuthGuard.requireLogin(context);

          if (!allowed || !mounted) return;

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const QurvestPage(),
            ),
          );
        },
      ),
    ];
  }

  List<ExpandableFeatureCard> _otherFeatures() {
    return [
      ExpandableFeatureCard(
        icon: Icons.calendar_month_outlined,
        title: 'Kalender Islam',
        subtitle: 'Jadwal kurban & hari besar Islam',
        popular: true,
        longDescription:
            'Cek tanggalan Hijriah harian yang akurat. Dilengkapi dengan penanda hari-hari besar Islam dan jadwal puasa sunnah (seperti Arafah dan Tarwiyah) sepanjang tahun.',
        onButtonPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const KalenderPage(),
            ),
          );
        },
      ),
      ExpandableFeatureCard(
        icon: Icons.savings_outlined,
        title: 'Trendharga',
        subtitle: 'Pantau grafik harga pasar hewan',
        popular: true,
        longDescription:
            'Transparansi harga sapi dan kambing di ujung jari Anda. Lihat riwayat grafik harga terkini dan proyeksi kenaikan menjelang Idul Adha agar perencanaan dana lebih presisi.',
        onButtonPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TrendhargaPage(),
            ),
          );
        },
      ),
      ExpandableFeatureCard(
        icon: Icons.menu_book_outlined,
        title: 'Edukasi Fiqih',
        subtitle: 'Pahami syarat sah ibadah kurban',
        popular: false,
        longDescription:
            'Pelajari tata cara, syarat sah hewan, dan hukum pembagian daging kurban sesuai sunnah. Pastikan ibadah Anda sempurna berdasarkan dalil yang sahih.',
        onButtonPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const EdukasiPage(),
            ),
          );
        },
      ),
    ];
  }

  List<ExpandableFeatureCard> _partnershipFeatures() {
    return [
      ExpandableFeatureCard(
        icon: Icons.support_agent_outlined,
        title: 'Kemitraan',
        subtitle: 'Gabung jadi mitra peternak kami',
        popular: true,
        longDescription:
            'Bergabunglah dalam ekosistem Qurbankan. Daftarkan peternakan Anda, jangkau ribuan pembeli digital, dan tingkatkan penjualan hewan kurban dengan sistem yang transparan.',
        onButtonPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const KemitraanPage(),
            ),
          );
        },
      ),
    ];
  }

  // =====================================================
  // SEARCH
  // =====================================================

  bool _matchesSearch(ExpandableFeatureCard feature) {
    if (_searchQuery.isEmpty) return true;

    final searchableText = [
      feature.title,
      feature.subtitle,
      feature.longDescription,
    ].join(' ').toLowerCase();

    return searchableText.contains(_searchQuery);
  }

  bool get _hasSearchResults {
    final allFeatures = [
      ..._transactionFeatures(),
      ..._serviceFeatures(),
      ..._otherFeatures(),
      ..._partnershipFeatures(),
    ];

    return allFeatures.any(_matchesSearch);
  }

  // =====================================================
  // BUILD
  // =====================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBg,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _banner(),

              const SizedBox(height: 17),

              _searchBar(),

              const SizedBox(height: 17),

              if (_searchQuery.isNotEmpty && !_hasSearchResults)
                _emptySearchResult()
              else ...[
                _buildFeatureSection(
                  'Transaksi & Marketplace',
                  darkGreen,
                  _transactionFeatures(),
                ),

                _buildFeatureSection(
                  'Inovasi & Layanan Unggulan',
                  orange,
                  _serviceFeatures(),
                ),

                _buildFeatureSection(
                  'Fitur - Fitur lainnya',
                  orange,
                  _otherFeatures(),
                ),

                _buildFeatureSection(
                  'Kemitraan & Pusat Bantuan',
                  orange,
                  _partnershipFeatures(),
                ),

                if (_searchQuery.isEmpty) ...[
                  const SizedBox(height: 2),
                  _guaranteeCard(),
                ],
              ],

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // FEATURE SECTION DAN FILTER
  // =====================================================

  Widget _buildFeatureSection(
    String title,
    Color color,
    List<ExpandableFeatureCard> features,
  ) {
    final filteredFeatures = features.where(_matchesSearch).toList();

    if (filteredFeatures.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(title, color: color),

        const SizedBox(height: 15),

        ...filteredFeatures.map((feature) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: ExpandableFeatureCard(
              key: ValueKey(feature.title),
              icon: feature.icon,
              title: feature.title,
              subtitle: feature.subtitle,
              longDescription: feature.longDescription,
              popular: feature.popular,
              onButtonPressed: feature.onButtonPressed,
              isExpanded: _expandedFeature == feature.title,
              onToggle: () {
                setState(() {
                  if (_expandedFeature == feature.title) {
                    _expandedFeature = null;
                  } else {
                    _expandedFeature = feature.title;
                  }
                });
              },
            ),
          );
        }),
      ],
    );
  }

  Widget _emptySearchResult() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 35,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 45,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 12),
          const Text(
            'Fitur Tidak Ditemukan',
            style: TextStyle(
              color: textDark,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Tidak ada fitur yang cocok dengan "$_searchQuery". Coba kata kunci lainnya.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: textMuted,
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // BANNER
  // =====================================================

  Widget _banner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: double.infinity,
        height: 166,
        child: Image.asset(
          'resources/menu_banner.png',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: const Color(0xFF007A50),
              alignment: Alignment.center,
              child: const Text(
                'Menu Fitur Aplikasi',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // =====================================================
  // SEARCH BAR
  // =====================================================

  Widget _searchBar() {
    return Container(
      height: 47,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.manage_search,
            color: darkGreen,
            size: 20,
          ),

          const SizedBox(width: 7),

          Expanded(
            child: TextField(
              controller: _searchController,
              textAlignVertical: TextAlignVertical.center,
              style: const TextStyle(
                fontSize: 12,
                color: textDark,
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.trim().toLowerCase();
                  _expandedFeature = null;
                });
              },
              decoration: const InputDecoration(
                hintText:
                    'Cari layanan, fitur, panduan, atau sertifikat...',
                hintStyle: TextStyle(
                  color: Color(0xFF89918D),
                  fontSize: 12,
                ),
                border: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          ),

          GestureDetector(
            onTap: () {
              if (_searchController.text.isNotEmpty) {
                _searchController.clear();

                setState(() {
                  _searchQuery = '';
                  _expandedFeature = null;
                });
              }
            },
            child: Icon(
              _searchController.text.isEmpty
                  ? Icons.search
                  : Icons.close,
              size: 20,
              color: darkGreen,
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // SECTION TITLE
  // =====================================================

  Widget _sectionTitle(
    String title, {
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
        ),

        const SizedBox(width: 4),

        Text(
          title,
          style: const TextStyle(
            color: darkGreen,
            fontSize: 16,
            height: 1.2,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  // =====================================================
  // GUARANTEE CARD
  // =====================================================

  Widget _guaranteeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFE9ECFF),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: darkGreen,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.verified_user_outlined,
              color: Colors.white,
              size: 21,
            ),
          ),

          const SizedBox(width: 12),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Jaminan Amanah & Syariah 100%',
                  style: TextStyle(
                    color: darkGreen,
                    fontSize: 15,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                SizedBox(height: 3),

                Text(
                  'Diawasi Dewan Syariah Nasional, Dewan Pakar '
                  'Peternakan IPB, & Sertifikasi Halal.',
                  style: TextStyle(
                    color: textMuted,
                    fontSize: 11,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =========================================================
// EXPANDABLE FEATURE CARD
// =========================================================

class ExpandableFeatureCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String longDescription;
  final bool popular;
  final VoidCallback? onButtonPressed;

  // State dropdown dikendalikan oleh MenuPage.
  final bool isExpanded;
  final VoidCallback? onToggle;

  const ExpandableFeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.longDescription,
    this.popular = false,
    this.onButtonPressed,
    this.isExpanded = false,
    this.onToggle,
  });

  @override
  State<ExpandableFeatureCard> createState() =>
      _ExpandableFeatureCardState();
}

class _ExpandableFeatureCardState
    extends State<ExpandableFeatureCard> {
  final Color darkGreen = const Color(0xFF004D2B);
  final Color iconBg = const Color(0xFFD6E6DF);
  final Color textDark = const Color(0xFF172238);
  final Color textMuted = const Color(0xFF59635F);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onToggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
          border: widget.isExpanded
              ? Border.all(
                  color: darkGreen.withOpacity(0.3),
                  width: 1.5,
                )
              : null,
          boxShadow: const [
            BoxShadow(
              color: Color(0x08000000),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            // BARIS ATAS
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: iconBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    widget.icon,
                    color: darkGreen,
                    size: 23,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              widget.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: textDark,
                                fontSize: 16,
                                height: 1.15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),

                          if (widget.popular) ...[
                            const SizedBox(width: 7),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFDDBB),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                'Populer',
                                style: TextStyle(
                                  color: Color(0xFF4D351D),
                                  fontSize: 10,
                                  height: 1,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),

                      const SizedBox(height: 3),

                      Text(
                        widget.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: textMuted,
                          fontSize: 12,
                          height: 1.15,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 5),

                AnimatedRotation(
                  turns: widget.isExpanded ? 0.25 : 0.0,
                  duration: const Duration(milliseconds: 300),
                  child: const Icon(
                    Icons.chevron_right,
                    color: Color(0xFF7C8781),
                    size: 22,
                  ),
                ),
              ],
            ),

            // DESKRIPSI DAN TOMBOL
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: widget.isExpanded
                  ? Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 12),
                      padding: const EdgeInsets.only(top: 12),
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: Colors.grey.shade200,
                            width: 1,
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            widget.longDescription,
                            style: TextStyle(
                              color: textMuted,
                              fontSize: 13,
                              height: 1.5,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Align(
                            alignment: Alignment.centerRight,
                            child: SizedBox(
                              height: 36,
                              child: ElevatedButton(
                                onPressed: widget.onButtonPressed ??
                                    () {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Halaman belum tersedia',
                                          ),
                                        ),
                                      );
                                    },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: darkGreen,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Selengkapnya',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    SizedBox(width: 4),

                                    Icon(
                                      Icons.arrow_forward,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
