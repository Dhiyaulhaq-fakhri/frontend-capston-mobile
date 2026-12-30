// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:frontend_capston/features/information/presentation/pages/edukasi_page.dart';
import 'package:frontend_capston/features/information/presentation/pages/kalender_page.dart';
import 'package:frontend_capston/features/auth/presentation/pages/login_page.dart';
import 'package:frontend_capston/features/pages/qurvest_page.dart';
import 'package:frontend_capston/features/information/presentation/pages/trendharga_page.dart';
import 'package:frontend_capston/services/auth_service.dart';
import 'package:frontend_capston/features/notification/presentation/pages/notifikasi_page.dart';
import 'package:frontend_capston/core/auth_guard.dart';
import 'package:frontend_capston/features/marketplace/presentation/pages/catalog_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _userName = 'Pengguna';
  bool _isLoggedIn = false;

  final Color primaryGreen = const Color(0xFF006B3F);
  final Color lightGreen = const Color(0xFFC8F5D2);
  final Color darkGreen = const Color(0xFF003822);

  @override
  void initState() {
    super.initState();
    _loadLoggedInUser();
  }

  // Memeriksa status login dan mengambil nama pengguna.
  Future<void> _loadLoggedInUser() async {
    final user = await AuthService.getUser();

    if (!mounted) return;

    setState(() {
      _isLoggedIn = user != null;

      final name = user?['name']?.toString().trim();

      _userName = (_isLoggedIn && name != null && name.isNotEmpty)
          ? name
          : 'Pengguna';
    });
  }

  // Membuka halaman login.
  Future<void> _openLogin() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );

    if (!mounted) return;

    await _loadLoggedInUser();
  }

  // Membuka notifikasi hanya jika pengguna sudah login.
  Future<void> _openNotifications() async {
    final allowed = await AuthGuard.requireLogin(context);

    if (!allowed || !mounted) return;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NotifikasiPage(
          onOpenOrder: (orderId) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Detail pesanan ID $orderId belum dihubungkan.'),
              ),
            );
          },
        ),
      ),
    );
  }

  // Logout dan kembali menggunakan Home sebagai tamu.
  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        content: const Text(
          'Kamu harus login kembali untuk menggunakan fitur akun.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF006B3F),
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    await AuthService.logout();

    if (!mounted) return;

    setState(() {
      _isLoggedIn = false;
      _userName = 'Pengguna';
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Berhasil keluar dari akun.')));
  }

  void _openCatalog(String type) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CatalogPage(initialType: type)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGreen,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: primaryGreen,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        ClipOval(
                          child: Container(
                            width: 36,
                            height: 36,
                            color: Colors.white,
                            padding: const EdgeInsets.all(6),
                            child: Image.asset(
                              'resources/Icon 1.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Selamat Datang',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                _userName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // NOTIFIKASI - TETAP TAMPIL
                        IconButton(
                          tooltip: 'Notifikasi',
                          onPressed: _openNotifications,
                          icon: const Icon(
                            Icons.notifications_none_rounded,
                            color: Colors.white,
                          ),
                        ),

                        // LOGIN / LOGOUT SESUAI STATUS AKUN
                        IconButton(
                          tooltip: _isLoggedIn ? 'Keluar' : 'Login',
                          onPressed: _isLoggedIn ? _logout : _openLogin,
                          icon: Icon(
                            _isLoggedIn
                                ? Icons.logout_rounded
                                : Icons.login_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // BANNER PROMO
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          'resources/Iklan 4.jpg',
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              _buildCountdownCard(),

              // MENU ICON
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildMenuIcon(
                      context,
                      Icons.trending_up,
                      'Qurvest',
                      onTap: () async {
                        final allowed = await AuthGuard.requireLogin(context);

                        if (!allowed || !context.mounted) return;

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const QurvestPage(),
                          ),
                        );
                      },
                    ),

                    _buildMenuIcon(
                      context,
                      Icons.menu_book,
                      'Edukasi',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const EdukasiPage(),
                          ),
                        );
                      },
                    ),

                    _buildMenuIcon(
                      context,
                      Icons.calendar_month,
                      'Kalender',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const KalenderPage(),
                          ),
                        );
                      },
                    ),

                    _buildMenuIcon(
                      context,
                      Icons.monetization_on,
                      'Trendharga',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TrendhargaPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // PILIH HEWAN
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Container(
                      width: 5,
                      height: 22,
                      decoration: BoxDecoration(
                        color: primaryGreen,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(width: 9),
                    const Text(
                      'Temukan Hewan Qurban',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF173D2C),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 5),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Pilih jenis hewan yang ingin Anda cari.',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ),

              const SizedBox(height: 14),

              // GRID CARD HEWAN
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.48,
                  children: [
                    _buildAnimalCard(
                      title: 'Kambing',
                      description: 'Pilihan ideal untuk kurban individu.',
                      imagePath: 'resources/kambing 1.png',
                      icon: Icons.pets,
                      onTap: () => _openCatalog('Kambing'),
                    ),

                    _buildAnimalCard(
                      title: 'Domba',
                      description: 'Domba berkualitas untuk ibadah kurban.',
                      imagePath: 'resources/domba 1.png',
                      icon: Icons.pets,
                      onTap: () => _openCatalog('Domba'),
                    ),

                    _buildAnimalCard(
                      title: 'Sapi',
                      description: 'Pilihan sapi untuk kurban bersama.',
                      imagePath: 'resources/sapi 1.png',
                      icon: Icons.agriculture,
                      onTap: () => _openCatalog('Sapi'),
                    ),

                    _buildAnimalCard(
                      title: 'Kerbau',
                      description: 'Temukan kerbau pilihan untuk kurban.',
                      imagePath: 'resources/kerbau 1.png',
                      icon: Icons.agriculture,
                      onTap: () => _openCatalog('Kerbau'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }

  // MENU ICON
  Widget _buildMenuIcon(
    BuildContext context,
    IconData icon,
    String label, {
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap:
          onTap ??
          () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Fitur $label segera hadir!')),
            );
          },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: primaryGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // CARD HEWAN
  Widget _buildAnimalCard({
    required String title,
    required String description,
    required String imagePath,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.only(
            left: 10,
            top: 10,
            bottom: 0,
            right: 0,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF17452F),
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 10,
                        height: 1.3,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const _HoverLihatButton(),
                  ],
                ),
              ),

              const SizedBox(width: 4),

              // GAMBAR
              // GAMBAR HEWAN
              Expanded(
                flex: 6,
                child: ClipRect(
                  child: FittedBox(
                    fit: BoxFit.fitHeight,
                    alignment: Alignment.bottomRight,
                    clipBehavior: Clip.hardEdge,
                    child: Transform.flip(
                      flipX: true,
                      child: Image.asset(
                        imagePath,
                        height: 170,
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                        errorBuilder: (_, __, ___) =>
                            Icon(icon, size: 60, color: primaryGreen),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // COUNTDOWN IDUL ADHA
  Widget _buildCountdownCard() {
    return StreamBuilder<int>(
      stream: Stream.periodic(const Duration(seconds: 1), (count) => count),
      initialData: 0,
      builder: (context, snapshot) {
        final targetDate = DateTime(2027, 5, 17);
        final difference = targetDate.difference(DateTime.now());

        final remaining = difference.isNegative ? Duration.zero : difference;

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [primaryGreen, darkGreen],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: darkGreen.withOpacity(0.15),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.nights_stay_outlined,
                    color: Color(0xFFE5C47E),
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Idul Adha sudah semakin dekat!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Image.asset(
                    'resources/coutdown 1.png',
                    width: 60,
                    height: 60,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildTimeBox('${remaining.inDays}', 'Hari'),
                        _buildTimeBox('${remaining.inHours % 24}', 'Jam'),
                        _buildTimeBox('${remaining.inMinutes % 60}', 'Menit'),
                        _buildTimeBox('${remaining.inSeconds % 60}', 'Detik'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // KOTAK WAKTU COUNTDOWN
  Widget _buildTimeBox(String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFFE5C47E).withOpacity(0.35),
          width: 0.8,
        ),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFFFFD98E),
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _HoverLihatButton extends StatefulWidget {
  const _HoverLihatButton();

  @override
  State<_HoverLihatButton> createState() => _HoverLihatButtonState();
}

class _HoverLihatButtonState extends State<_HoverLihatButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: _isHovered ? const Color(0xFF006B3F) : const Color(0xFFE8F5EE),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.arrow_forward_rounded,
              color: _isHovered ? Colors.white : const Color(0xFF006B3F),
              size: 14,
            ),
            const SizedBox(width: 4),
            Text(
              'Lihat',
              style: TextStyle(
                color: _isHovered ? Colors.white : const Color(0xFF006B3F),
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
