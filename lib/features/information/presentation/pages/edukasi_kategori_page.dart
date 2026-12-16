
import 'package:flutter/material.dart';
import '../../data/edukasi_data.dart';
import 'edukasi_detail_page.dart';

class EdukasiKategoriPage extends StatelessWidget {
  final EdukasiKategori kategori;

  const EdukasiKategoriPage({
    super.key,
    required this.kategori,
  });

  static const Color _background = Color(0xFFF6F8F3);
  static const Color _darkGreen = Color(0xFF244B35);
  static const Color _primaryGreen = Color(0xFF38734D);

  Color _parseColor(String value) {
    return Color(int.parse(value));
  }

  IconData _getSubcategoryIcon(int index) {
    const icons = [
      Icons.menu_book_rounded,
      Icons.auto_stories_rounded,
      Icons.lightbulb_outline_rounded,
      Icons.school_rounded,
      Icons.library_books_rounded,
      Icons.bookmark_outline_rounded,
    ];

    return icons[index % icons.length];
  }

  @override
  Widget build(BuildContext context) {
    final warna = _parseColor(kategori.warna);

    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCategoryBanner(warna),
                    _buildSectionHeader(),
                    _buildSubcategoryList(context),
                    _buildLearningTips(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
      child: Row(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(13),
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.arrow_back_rounded,
                color: _darkGreen,
              ),
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Kategori Edukasi',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: _darkGreen,
                  ),
                ),
                Text(
                  kategori.judul,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBanner(Color warna) {
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 8, 18, 23),
      padding: const EdgeInsets.all(21),
      decoration: BoxDecoration(
        color: warna,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -8,
            top: -15,
            child: Icon(
              Icons.auto_stories_rounded,
              size: 115,
              color: _darkGreen.withOpacity(0.08),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.55),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'RUANG BELAJAR ISLAM',
                  style: TextStyle(
                    fontSize: 9,
                    letterSpacing: 1,
                    fontWeight: FontWeight.bold,
                    color: _darkGreen,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                kategori.judul,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: _darkGreen,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                kategori.pengantar,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.6,
                  color: _darkGreen.withOpacity(0.85),
                ),
              ),
              const SizedBox(height: 17),
              Row(
                children: [
                  const Icon(
                    Icons.library_books_rounded,
                    size: 16,
                    color: _darkGreen,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    '${kategori.subkategori.length} topik pembelajaran',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: _darkGreen,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Pilih Topik Pembelajaran',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: _darkGreen,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Mulai dari topik yang paling ingin kamu pahami.',
            style: TextStyle(
              fontSize: 11,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubcategoryList(BuildContext context) {
    if (kategori.subkategori.isEmpty) {
      return _buildEmptyState();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: kategori.subkategori.length,
        separatorBuilder: (_, __) => const SizedBox(height: 11),
        itemBuilder: (context, index) {
          final subkategori = kategori.subkategori[index];

          return _buildSubcategoryCard(
            context,
            subkategori,
            index,
          );
        },
      ),
    );
  }

  Widget _buildSubcategoryCard(
    BuildContext context,
    EdukasiSubkategori subkategori,
    int index,
  ) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(19),
      child: InkWell(
        borderRadius: BorderRadius.circular(19),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EdukasiDetailPage(
                kategori: kategori,
                subkategori: subkategori,
              ),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            border: Border.all(
              color: const Color(0xFFE9EEE7),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 49,
                height: 49,
                decoration: BoxDecoration(
                  color: _parseColor(kategori.warna),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  _getSubcategoryIcon(index),
                  color: _darkGreen,
                  size: 23,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subkategori.judul,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: _darkGreen,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subkategori.deskripsi,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        height: 1.4,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${subkategori.materi.length} materi tersedia',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: _primaryGreen,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 15,
                color: Colors.black38,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.menu_book_rounded,
            size: 45,
            color: _primaryGreen,
          ),
          SizedBox(height: 12),
          Text(
            'Materi sedang disiapkan',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: _darkGreen,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Topik pembelajaran untuk kategori ini akan segera dilengkapi.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              height: 1.5,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLearningTips() {
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 22, 18, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EFE5),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.tips_and_updates_outlined,
            color: _primaryGreen,
            size: 22,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Tips belajar: pahami satu topik terlebih dahulu, '
              'perhatikan dalil yang disertakan, kemudian coba '
              'terapkan ilmunya dalam kehidupan sehari-hari.',
              style: TextStyle(
                fontSize: 11,
                height: 1.6,
                color: _darkGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
