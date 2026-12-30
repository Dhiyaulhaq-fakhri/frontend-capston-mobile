
import 'package:flutter/material.dart';

import 'package:frontend_capston/services/auth_service.dart';
import 'package:frontend_capston/core/auth_guard.dart';
import 'package:frontend_capston/features/services/presentation/pages/kemitraan_page.dart';
import 'package:frontend_capston/features/auth/presentation/pages/login_page.dart';
import 'package:frontend_capston/features/pages/tabungan_page.dart';
import 'package:frontend_capston/features/notification/presentation/pages/notifikasi_page.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  final Color darkGreen = const Color(0xFF0B3D20);
  final Color lightGreen = const Color(0xFFA7F3A0);

  String _name = 'Pengguna';
  String _email = '';

  bool _isLoading = true;
  bool _isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  // Memeriksa status login dan mengambil data pengguna.
  Future<void> _loadProfile() async {
    try {
      final token = await AuthService.getToken();
      final user = await AuthService.getUser();

      final isLoggedIn =
          token != null && token.isNotEmpty && user != null;

      if (!mounted) return;

      setState(() {
        _isLoggedIn = isLoggedIn;
        _name = isLoggedIn
            ? user['name']?.toString() ?? 'Pengguna'
            : 'Pengguna';
        _email = isLoggedIn
            ? user['email']?.toString() ?? ''
            : '';
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoggedIn = false;
        _name = 'Pengguna';
        _email = '';
        _isLoading = false;
      });
    }
  }

  // Membuka halaman tabungan dengan pemeriksaan login.
  Future<void> _openTabungan() async {
    final allowed = await AuthGuard.requireLogin(context);

    if (!allowed || !mounted) return;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const TabunganPage(),
      ),
    );

    if (mounted) {
      await _loadProfile();
    }
  }

  // Navigasi menu profil.
  Future<void> _navigateTo(String title) async {
    if (title == 'Pemberitahuan') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const NotifikasiPage(),
        ),
      );
      return;
    }

    if (title == 'Buka Kemitraan') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const KemitraanPage(),
        ),
      );
      return;
    }

    if (title == 'Rekening & Metode Pembayaran') {
      final allowed = await AuthGuard.requireLogin(context);

      if (!allowed || !mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Fitur Rekening & Metode Pembayaran segera menyusul!',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (title == 'Pusat Bantuan') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Fitur Pusat Bantuan segera menyusul!'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  // Dialog konfirmasi logout.
  Future<void> _showLogoutDialog() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Keluar dari Akun'),
        content: const Text(
          'Apakah kamu yakin ingin keluar dari akun?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, false);
            },
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, true);
            },
            child: const Text(
              'Keluar',
              style: TextStyle(
                color: Color(0xFFB91C1C),
              ),
            ),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    await AuthService.logout();

    if (!mounted) return;

    setState(() {
      _isLoggedIn = false;
      _name = 'Pengguna';
      _email = '';
    });

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginPage(),
      ),
      (route) => false,
    );
  }

  // Membuka halaman login.
  Future<void> _openLogin() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginPage(),
      ),
    );

    if (mounted) {
      await _loadProfile();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F6),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeaderCard(),

              const SizedBox(height: 12),

              _buildWalletCard(),

              const SizedBox(height: 24),

              _buildSectionTitle('Layanan & Kelola Akun'),

              _buildMenuGroup([
                _MenuItem(
                  Icons.notifications_none_rounded,
                  'Pemberitahuan',
                ),
                _MenuItem(
                  Icons.shield_outlined,
                  'Buka Kemitraan',
                ),
                _MenuItem(
                  Icons.account_balance_outlined,
                  'Rekening & Metode Pembayaran',
                ),
              ]),

              const SizedBox(height: 24),

              _buildSectionTitle('Kepatuhan Syariah & Bantuan'),

              _buildMenuGroup([
                _MenuItem(
                  Icons.support_agent_rounded,
                  'Pusat Bantuan',
                ),
              ]),

              const SizedBox(height: 24),

              // Tombol menyesuaikan status login.
              if (_isLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: CircularProgressIndicator(),
                  ),
                )
              else if (_isLoggedIn)
                _buildLogoutButton()
              else
                _buildLoginButton(),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  // Header profil pengguna.
  Widget _buildHeaderCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      decoration: BoxDecoration(
        color: darkGreen,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Center(
            child: Text(
              'Profil Pengguna',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),

          const SizedBox(height: 16),

          const CircleAvatar(
            radius: 38,
            backgroundColor: Colors.white24,
            child: Icon(
              Icons.person,
              size: 42,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            _isLoading ? 'Memuat...' : _name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            _email,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F0E8),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.account_circle_outlined,
                  size: 14,
                  color: darkGreen,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    _isLoggedIn
                        ? 'Akun Terdaftar'
                        : 'Mode Tamu',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: darkGreen,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Kartu akses tabungan kurban.
  Widget _buildWalletCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: darkGreen,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.savings_outlined,
                size: 18,
                color: Colors.white70,
              ),
              SizedBox(width: 8),
              Text(
                'Tabungan Kurban',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          const Text(
            'Rencanakan tabungan kurbanmu',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Pantau saldo, target tabungan, simulasi, dan riwayat transaksi dalam satu halaman.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _openTabungan,
              icon: const Icon(
                Icons.arrow_forward_rounded,
                size: 16,
              ),
              label: const Text('Lihat Tabungan'),
              style: ElevatedButton.styleFrom(
                backgroundColor: lightGreen,
                foregroundColor: darkGreen,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                ),
                textStyle: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Judul kelompok menu.
  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 4,
        bottom: 8,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Color(0xFF2C3E50),
        ),
      ),
    );
  }

  // Grup menu dengan Material agar efek klik ListTile terlihat.
  Widget _buildMenuGroup(List<_MenuItem> items) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            _buildMenuTile(items[i]),

            if (i != items.length - 1)
              const Divider(
                height: 1,
                indent: 16,
                endIndent: 16,
              ),
          ],
        ],
      ),
    );
  }

  // Item menu.
  Widget _buildMenuTile(_MenuItem item) {
    return ListTile(
      tileColor: Colors.white,
      splashColor: darkGreen.withOpacity(0.08),
      onTap: () => _navigateTo(item.title),
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFFEEF0FB),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          item.icon,
          size: 20,
          color: darkGreen,
        ),
      ),
      title: Text(
        item.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        size: 20,
      ),
    );
  }

  // Tombol masuk ketika pengguna belum login.
  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: _openLogin,
        icon: const Icon(
          Icons.login_rounded,
          size: 18,
        ),
        label: const Text('Masuk ke Akun'),
        style: ElevatedButton.styleFrom(
          backgroundColor: darkGreen,
          foregroundColor: Colors.white,
          elevation: 0,
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  // Tombol keluar ketika pengguna sudah login.
  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: _showLogoutDialog,
        icon: const Icon(
          Icons.logout_rounded,
          size: 18,
        ),
        label: const Text('Keluar dari Akun'),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFEE2E2),
          foregroundColor: const Color(0xFFB91C1C),
          elevation: 0,
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

// Model item menu profil.
class _MenuItem {
  final IconData icon;
  final String title;

  const _MenuItem(this.icon, this.title);
}
