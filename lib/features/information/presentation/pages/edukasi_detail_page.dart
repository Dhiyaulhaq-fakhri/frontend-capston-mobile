
import 'package:flutter/material.dart';
import '../../data/edukasi_data.dart';

class EdukasiDetailPage extends StatelessWidget {
  final EdukasiKategori kategori;
  final EdukasiSubkategori subkategori;

  const EdukasiDetailPage({
    super.key,
    required this.kategori,
    required this.subkategori,
  });

  static const Color _background = Color(0xFFF6F8F3);
  static const Color _darkGreen = Color(0xFF244B35);
  static const Color _primaryGreen = Color(0xFF38734D);

  Color _parseColor(String value) {
    return Color(int.parse(value));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: subkategori.materi.isEmpty
                  ? _buildEmptyState(context)
                  : _buildContent(context),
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
                  'Materi Pembelajaran',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: _darkGreen,
                  ),
                ),
                Text(
                  kategori.judul,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFE7EFE5),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: _primaryGreen,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 35),
      children: [
        _buildIntroCard(),
        const SizedBox(height: 22),
        _buildMaterialHeader(),
        const SizedBox(height: 13),
        ...subkategori.materi.asMap().entries.map((entry) {
          final index = entry.key;
          final materi = entry.value;

          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _buildMaterialCard(
              context,
              materi,
              index,
            ),
          );
        }),
        _buildLearningReminder(),
      ],
    );
  }

  Widget _buildIntroCard() {
    final warna = _parseColor(kategori.warna);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: warna,
        borderRadius: BorderRadius.circular(23),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            kategori.judul.toUpperCase(),
            style: const TextStyle(
              fontSize: 10,
              letterSpacing: 1.1,
              fontWeight: FontWeight.bold,
              color: _darkGreen,
            ),
          ),
          const SizedBox(height: 11),
          Text(
            subkategori.judul,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: _darkGreen,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            subkategori.deskripsi,
            style: const TextStyle(
              fontSize: 12,
              height: 1.6,
              color: _darkGreen,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.55),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.library_books_rounded,
                  size: 15,
                  color: _darkGreen,
                ),
                const SizedBox(width: 7),
                Text(
                  '${subkategori.materi.length} materi pembelajaran',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: _darkGreen,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMaterialHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Daftar Materi',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: _darkGreen,
          ),
        ),
        SizedBox(height: 5),
        Text(
          'Pilih materi untuk mulai membaca dan memahami.',
          style: TextStyle(
            fontSize: 11,
            color: Colors.black54,
          ),
        ),
      ],
    );
  }

  Widget _buildMaterialCard(
    BuildContext context,
    EdukasiMateri materi,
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
              builder: (_) => EdukasiBacaPage(
                kategori: kategori,
                subkategori: subkategori,
                materi: materi,
              ),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            border: Border.all(
              color: const Color(0xFFE9EEE7),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8EFE5),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    '${index + 1}'.padLeft(2, '0'),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: _primaryGreen,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      materi.judul,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: _darkGreen,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      materi.ringkasan,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        height: 1.5,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(
                          Icons.menu_book_rounded,
                          size: 13,
                          color: _primaryGreen,
                        ),
                        SizedBox(width: 5),
                        Text(
                          'Baca materi',
                          style: TextStyle(
                            fontSize: 10,
                            color: _primaryGreen,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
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

  Widget _buildLearningReminder() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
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
            size: 22,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Luangkan waktu untuk memahami setiap materi. '
              'Tidak perlu terburu-buru, yang terpenting adalah '
              'ilmu yang dipelajari dapat diamalkan.',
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

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 95,
              height: 95,
              decoration: BoxDecoration(
                color: const Color(0xFFE8EFE5),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                color: _primaryGreen,
                size: 45,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Materi Belum Tersedia',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: _darkGreen,
              ),
            ),
            const SizedBox(height: 9),
            Text(
              'Materi untuk topik ${subkategori.judul} sedang disiapkan. '
              'Silakan kunjungi kembali nanti.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                height: 1.6,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 22),
            OutlinedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_rounded),
              label: const Text('Kembali ke kategori'),
              style: OutlinedButton.styleFrom(
                foregroundColor: _primaryGreen,
                side: const BorderSide(color: _primaryGreen),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =======================================================
// HALAMAN MEMBACA MATERI
// =======================================================

class EdukasiBacaPage extends StatelessWidget {
  final EdukasiKategori kategori;
  final EdukasiSubkategori subkategori;
  final EdukasiMateri materi;

  const EdukasiBacaPage({
    super.key,
    required this.kategori,
    required this.subkategori,
    required this.materi,
  });

  static const Color _background = Color(0xFFF6F8F3);
  static const Color _darkGreen = Color(0xFF244B35);
  static const Color _primaryGreen = Color(0xFF38734D);

  bool get _menggunakanBlok => materi.blokKonten.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 35),
                children: [
                  _buildTitleCard(),
                  const SizedBox(height: 20),
                  _buildSummary(),

                  if (_menggunakanBlok) ...[
                    const SizedBox(height: 24),
                    ...materi.blokKonten.map(
                      (blok) => Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: _buildBlokKonten(blok),
                      ),
                    ),
                  ] else ...[
                    const SizedBox(height: 23),
                    _buildDiscussion(),

                    if (materi.dalil.isNotEmpty) ...[
                      const SizedBox(height: 23),
                      _buildDalilSection(),
                    ],

                    if (materi.catatan.isNotEmpty) ...[
                      const SizedBox(height: 23),
                      _buildNotesSection(),
                    ],
                  ],

                  if (materi.referensi.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    _buildReference(),
                  ],

                  if (materi.materiTerkait.isNotEmpty) ...[
                    const SizedBox(height: 23),
                    _buildRelatedMaterials(),
                  ],

                  const SizedBox(height: 10),
                  _buildEndCard(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // HEADER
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
          const Expanded(
            child: Text(
              'Baca Materi',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: _darkGreen,
              ),
            ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFE8EFE5),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: _primaryGreen,
            ),
          ),
        ],
      ),
    );
  }

  // JUDUL MATERI
  Widget _buildTitleCard() {
    return Container(
      padding: const EdgeInsets.all(20),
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
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            kategori.judul.toUpperCase(),
            style: TextStyle(
              color: Colors.white.withOpacity(0.75),
              fontSize: 9,
              letterSpacing: 1.1,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            subkategori.judul,
            style: TextStyle(
              color: Colors.white.withOpacity(0.85),
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            materi.judul,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              height: 1.35,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 13),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.14),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.auto_stories_rounded,
                  color: Colors.white,
                  size: 14,
                ),
                SizedBox(width: 6),
                Text(
                  'Materi Edukasi Islam',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // RINGKASAN / PENGANTAR
  Widget _buildSummary() {
    return _sectionCard(
      title: 'Pengantar Materi',
      icon: Icons.subject_rounded,
      child: Text(
        materi.pengantar.isNotEmpty
            ? materi.pengantar
            : materi.ringkasan,
        style: const TextStyle(
          fontSize: 13,
          height: 1.8,
          color: Color(0xFF536357),
        ),
      ),
    );
  }

  // =====================================================
  // RENDERER BLOK KONTEN FLEKSIBEL
  // =====================================================

  Widget _buildBlokKonten(EdukasiBlokKonten blok) {
    switch (blok.jenis) {
      case 'paragraf':
        return _buildParagraf(blok);

      case 'daftar':
        return _buildDaftar(blok);

      case 'langkah':
        return _buildLangkah(blok);

      case 'bacaan':
        return _buildBacaan(blok);

      case 'dalil':
        return _buildDalilBlok(blok);

      case 'tips':
        return _buildTips(blok);

      case 'kisah':
        return _buildKisah(blok);

      case 'kesimpulan':
        return _buildKesimpulan(blok);

      default:
        return _buildParagraf(blok);
    }
  }

  // PARAGRAF
  Widget _buildParagraf(EdukasiBlokKonten blok) {
    return _sectionCard(
      title: blok.judul,
      icon: Icons.menu_book_rounded,
      child: Text(
        blok.isi,
        style: const TextStyle(
          fontSize: 13,
          height: 1.9,
          color: Color(0xFF536357),
        ),
      ),
    );
  }

  // DAFTAR AMALAN / POIN
  Widget _buildDaftar(EdukasiBlokKonten blok) {
    return _sectionCard(
      title: blok.judul,
      icon: Icons.checklist_rounded,
      child: Column(
        children: blok.items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;

          return Padding(
            padding: EdgeInsets.only(
              bottom: index == blok.items.length - 1 ? 0 : 14,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 29,
                  height: 29,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8EFE5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: _primaryGreen,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.8,
                        color: Color(0xFF536357),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // LANGKAH-LANGKAH
  Widget _buildLangkah(EdukasiBlokKonten blok) {
    return _sectionCard(
      title: blok.judul,
      icon: Icons.format_list_numbered_rounded,
      child: Column(
        children: blok.items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          final isLast = index == blok.items.length - 1;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 35,
                child: Column(
                  children: [
                    Container(
                      width: 29,
                      height: 29,
                      decoration: BoxDecoration(
                        color: _primaryGreen,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    if (!isLast)
                      Container(
                        width: 2,
                        height: 42,
                        color: const Color(0xFFDCE8DA),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 5,
                    bottom: 22,
                  ),
                  child: Text(
                    item,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.8,
                      color: Color(0xFF536357),
                    ),
                  ),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  // BACAAN DOA / DZIKIR
  Widget _buildBacaan(EdukasiBlokKonten blok) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(
          blok.judul,
          Icons.record_voice_over_rounded,
        ),
        const SizedBox(height: 13),
        ...blok.bacaan.map((bacaan) {
          return _buildBacaanCard(bacaan);
        }),
        if (blok.isi.isNotEmpty) ...[
          const SizedBox(height: 10),
          _sectionCard(
            title: 'Keterangan',
            icon: Icons.info_outline_rounded,
            child: Text(
              blok.isi,
              style: const TextStyle(
                fontSize: 12,
                height: 1.8,
                color: Color(0xFF536357),
              ),
            ),
          ),
        ],
      ],
    );
  }

  // KARTU BACAAN ARAB
  Widget _buildBacaanCard(EdukasiDalil bacaan) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: const Color(0xFFE5EBE2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFE8EFE5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              bacaan.sumber,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: _primaryGreen,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            bacaan.arab,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: const TextStyle(
              fontSize: 25,
              height: 2,
              color: _darkGreen,
            ),
          ),
          if (bacaan.latin.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              bacaan.latin,
              style: const TextStyle(
                fontSize: 12,
                height: 1.9,
                fontStyle: FontStyle.italic,
                color: _primaryGreen,
              ),
            ),
          ],
          const SizedBox(height: 14),
          const Divider(color: Color(0xFFE9EEE7)),
          const SizedBox(height: 8),
          const Text(
            'Terjemahan',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: _darkGreen,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            bacaan.terjemahan,
            style: const TextStyle(
              fontSize: 12,
              height: 1.8,
              color: Color(0xFF536357),
            ),
          ),
          if (bacaan.keterangan.isNotEmpty) ...[
            const SizedBox(height: 13),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7F3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                bacaan.keterangan,
                style: const TextStyle(
                  fontSize: 10,
                  height: 1.7,
                  color: Colors.black54,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // DALIL PENDUKUNG
  Widget _buildDalilBlok(EdukasiBlokKonten blok) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(
          blok.judul,
          Icons.auto_stories_rounded,
        ),
        const SizedBox(height: 13),
        ...blok.bacaan.map((dalil) {
          return _buildBacaanCard(dalil);
        }),
        if (blok.isi.isNotEmpty)
          _sectionCard(
            title: 'Penjelasan',
            icon: Icons.info_outline_rounded,
            child: Text(
              blok.isi,
              style: const TextStyle(
                fontSize: 12,
                height: 1.8,
                color: Color(0xFF536357),
              ),
            ),
          ),
      ],
    );
  }

  // TIPS
  Widget _buildTips(EdukasiBlokKonten blok) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EFE5),
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: const Color(0xFFDCE8DA),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.lightbulb_rounded,
                color: _primaryGreen,
                size: 22,
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  blok.judul,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: _darkGreen,
                  ),
                ),
              ),
            ],
          ),
          if (blok.isi.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              blok.isi,
              style: const TextStyle(
                fontSize: 12,
                height: 1.8,
                color: Color(0xFF536357),
              ),
            ),
          ],
          if (blok.items.isNotEmpty) ...[
            const SizedBox(height: 14),
            ...blok.items.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 11),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.check_circle_rounded,
                      color: _primaryGreen,
                      size: 17,
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        item,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.7,
                          color: _darkGreen,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ],
      ),
    );
  }

  // KISAH / SEJARAH
  Widget _buildKisah(EdukasiBlokKonten blok) {
    return _sectionCard(
      title: blok.judul,
      icon: Icons.history_edu_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (blok.isi.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: Text(
                blok.isi,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.9,
                  color: Color(0xFF536357),
                ),
              ),
            ),
          ...blok.items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;

            return Padding(
              padding: const EdgeInsets.only(bottom: 13),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 27,
                    height: 27,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8EFE5),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: _primaryGreen,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.8,
                        color: Color(0xFF536357),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // KESIMPULAN
  Widget _buildKesimpulan(EdukasiBlokKonten blok) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EFE5),
        borderRadius: BorderRadius.circular(19),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.flag_rounded,
                color: _primaryGreen,
                size: 21,
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  blok.judul,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: _darkGreen,
                  ),
                ),
              ),
            ],
          ),
          if (blok.isi.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              blok.isi,
              style: const TextStyle(
                fontSize: 12,
                height: 1.8,
                color: Color(0xFF536357),
              ),
            ),
          ],
          if (blok.items.isNotEmpty) ...[
            const SizedBox(height: 10),
            ...blok.items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  '• $item',
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.7,
                    color: _darkGreen,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // =====================================================
  // TAMPILAN MATERI LAMA
  // =====================================================

  Widget _buildDiscussion() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(
          'Pembahasan',
          Icons.menu_book_rounded,
        ),
        const SizedBox(height: 13),
        ...materi.pembahasan.asMap().entries.map((entry) {
          final index = entry.key;
          final isi = entry.value;

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 27,
                  height: 27,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8EFE5),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: _primaryGreen,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Text(
                    isi,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.8,
                      color: Color(0xFF536357),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildDalilSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(
          'Dalil dan Landasan',
          Icons.auto_stories_rounded,
        ),
        const SizedBox(height: 13),
        ...materi.dalil.map((dalil) {
          return _buildBacaanCard(dalil);
        }),
      ],
    );
  }

  Widget _buildNotesSection() {
    return _sectionCard(
      title: 'Catatan Penting',
      icon: Icons.info_outline_rounded,
      child: Column(
        children: materi.catatan.map((catatan) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.check_circle_rounded,
                  size: 17,
                  color: _primaryGreen,
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    catatan,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.7,
                      color: Color(0xFF536357),
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // REFERENSI
  Widget _buildReference() {
    return _sectionCard(
      title: 'Referensi Pembelajaran',
      icon: Icons.menu_book_rounded,
      child: Text(
        materi.referensi.isEmpty
            ? 'Referensi belum dicantumkan.'
            : materi.referensi,
        style: const TextStyle(
          fontSize: 12,
          height: 1.7,
          color: Color(0xFF536357),
        ),
      ),
    );
  }

  // MATERI TERKAIT
  Widget _buildRelatedMaterials() {
    return _sectionCard(
      title: 'Materi Terkait',
      icon: Icons.link_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: materi.materiTerkait.map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                const Icon(
                  Icons.arrow_forward_rounded,
                  size: 16,
                  color: _primaryGreen,
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    item,
                    style: const TextStyle(
                      fontSize: 12,
                      color: _darkGreen,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // PENUTUP
  Widget _buildEndCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EFE5),
        borderRadius: BorderRadius.circular(19),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.favorite_rounded,
            color: _primaryGreen,
            size: 26,
          ),
          SizedBox(height: 9),
          Text(
            'Semoga Bermanfaat',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: _darkGreen,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Semoga ilmu yang dipelajari menjadi ilmu '
            'yang bermanfaat dan dapat diamalkan.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              height: 1.6,
              color: Color(0xFF536357),
            ),
          ),
        ],
      ),
    );
  }

  // KOMPONEN UMUM
  Widget _sectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          color: _primaryGreen,
          size: 21,
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: _darkGreen,
            ),
          ),
        ),
      ],
    );
  }

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(title, icon),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}
