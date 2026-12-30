
import 'package:flutter/material.dart';
import '../../data/edukasi_data.dart';
import 'edukasi_kategori_page.dart';

class EdukasiPage extends StatelessWidget {
  const EdukasiPage({super.key});

  static const Color _background = Color(0xFFF6F8F3);
  static const Color _darkGreen = Color(0xFF244B35);
  static const Color _primaryGreen = Color(0xFF38734D);

  IconData _getIcon(String name) {
    switch (name) {
      case 'book':
        return Icons.menu_book_rounded;
      case 'scale':
        return Icons.balance_rounded;
      case 'scroll':
        return Icons.article_rounded;
      case 'sun':
        return Icons.wb_sunny_rounded;
      case 'heart':
        return Icons.favorite_rounded;
      case 'moon':
        return Icons.nights_stay_rounded;
      case 'landmark':
        return Icons.account_balance_rounded;
      case 'coins':
        return Icons.payments_rounded;
      case 'calendar':
        return Icons.calendar_month_rounded;
      case 'users':
        return Icons.groups_rounded;
      default:
        return Icons.auto_stories_rounded;
    }
  }

  Color _parseColor(String value) {
    return Color(int.parse(value));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              _buildGreeting(),
              _buildAyatCard(),
              _buildCategoryHeader(),
              _buildCategoryGrid(context),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
      child: Row(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.arrow_back_rounded,
                color: _darkGreen,
              ),
            ),
          ),
          const SizedBox(width: 13),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ruang Edukasi',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: _darkGreen,
                  ),
                ),
                Text(
                  'Belajar Islam setiap hari',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFE7EFE5),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.auto_stories_rounded,
              color: _primaryGreen,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGreeting() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Assalamu’alaikum 👋',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: _darkGreen,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            EdukasiData.pengantar,
            style: const TextStyle(
              fontSize: 13,
              height: 1.6,
              color: Color(0xFF68766A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAyatCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF244B35),
            Color(0xFF397451),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(23),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF244B35).withOpacity(0.16),
            blurRadius: 15,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -8,
            top: -15,
            child: Icon(
              Icons.mosque_rounded,
              size: 105,
              color: Colors.white.withOpacity(0.07),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.auto_awesome_rounded,
                    color: Color(0xFFFFD98A),
                    size: 17,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    'AYAT PILIHAN HARI INI',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.85),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  EdukasiData.ayatArab,
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    height: 1.8,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                '"${EdukasiData.ayatTerjemahan}"',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  height: 1.6,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.13),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  EdukasiData.ayatHariIni,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Jelajahi Pengetahuan Islam',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: _darkGreen,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Pilih topik yang ingin kamu pelajari.',
            style: TextStyle(
              fontSize: 12,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: EdukasiData.kategori.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 13,
          mainAxisSpacing: 13,
          childAspectRatio: 1.12,
        ),
        itemBuilder: (context, index) {
          final kategori = EdukasiData.kategori[index];
          final warna = _parseColor(kategori.warna);

          return _buildCategoryCard(
            context,
            kategori,
            warna,
          );
        },
      ),
    );
  }

  Widget _buildCategoryCard(
    BuildContext context,
    EdukasiKategori kategori,
    Color warna,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(21),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EdukasiKategoriPage(
                kategori: kategori,
              ),
            ),
          );
        },
        child: Ink(
          decoration: BoxDecoration(
            color: warna,
            borderRadius: BorderRadius.circular(21),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(21),
            child: Stack(
              children: [
                Positioned(
                  right: -20,
                  top: -22,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.22),
                    ),
                  ),
                ),
                Positioned(
                  right: -12,
                  bottom: -32,
                  child: Container(
                    width: 105,
                    height: 105,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.25),
                        width: 13,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 43,
                            height: 43,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.65),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              _getIcon(kategori.ikon),
                              color: _darkGreen,
                              size: 23,
                            ),
                          ),
                          Icon(
                            Icons.arrow_outward_rounded,
                            color: _darkGreen.withOpacity(0.65),
                            size: 19,
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            kategori.judul,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.25,
                              fontWeight: FontWeight.bold,
                              color: _darkGreen,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            kategori.deskripsi,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              height: 1.3,
                              color: _darkGreen.withOpacity(0.75),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 23, 18, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EFE5),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.lightbulb_outline_rounded,
            color: _primaryGreen,
            size: 23,
          ),
          SizedBox(width: 11),
          Expanded(
            child: Text(
              'Belajar sedikit demi sedikit juga merupakan langkah baik. '
              'Yuk, terus tambah ilmu dan amalkan dalam kehidupan sehari-hari.',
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
