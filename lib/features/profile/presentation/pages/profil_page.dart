
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:frontend_capston/services/auth_service.dart';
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
  final Color primaryGreen = const Color(0xFF1B5E20);
  final Color darkGreen = const Color(0xFF0B3D20);
  final Color lightGreen = const Color(0xFFA7F3A0);

  String _name = 'Memuat nama...';
  String _email = '';
  String? _userId;

  double _balance = 0;
  double _target = 3500000;

  bool _isLoading = true;

  String get _tabunganKey => 'tabungan_data_$_userId';

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final user = await AuthService.getUser();

      if (user == null) {
        if (!mounted) return;
        setState(() {
          _name = 'Pengguna';
          _email = '';
          _isLoading = false;
        });
        return;
      }

      final id = user['id']?.toString();
      final email = user['email']?.toString() ?? '';

      // ID menjadi identitas penyimpanan catatan tabungan tiap akun.
      _userId = (id != null && id.isNotEmpty) ? id : email;

      final prefs = await SharedPreferences.getInstance();
      final savedData = prefs.getString(_tabunganKey);

      double target = 3500000;
      double total = 0;

      if (savedData != null) {
        final data = jsonDecode(savedData) as Map<String, dynamic>;
        target = (data['target'] as num?)?.toDouble() ?? target;

        final records = data['records'];
        if (records is List) {
          for (final record in records) {
            if (record is Map) {
              total += (record['amount'] as num?)?.toDouble() ?? 0;
            }
          }
        }
      }

      if (!mounted) return;

      setState(() {
        _name = user['name']?.toString() ?? 'Pengguna';
        _email = email;
        _target = target;
        _balance = total;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _name = 'Pengguna';
        _email = '';
        _isLoading = false;
      });
    }
  }

  Future<void> _openTabungan() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TabunganPage()),
    );

    // Ambil ulang data jika pengguna mengubah target atau catatan tabungan.
    if (mounted) await _loadProfile();
  }

  String _formatRupiah(double value) {
    final text = value.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );
    return 'Rp $text';
  }

  void _navigateTo(String title) {
    if (title == 'Tabungan Kurban') {
      _openTabungan();
      return;
    }

    if (title == 'Pemberitahuan') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const NotifikasiPage()),
      );
      return;
    }

    if (title == 'Buka Kemitraan') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const KemitraanPage()),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Fitur $title segera menyusul!'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: darkGreen,
      ),
    );
  }

  Future<void> _showLogoutDialog() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Keluar dari Akun'),
        content: const Text('Apakah kamu yakin ingin keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text(
              'Keluar',
              style: TextStyle(color: Color(0xFFB91C1C)),
            ),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    await AuthService.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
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
                _MenuItem(Icons.notifications_none_rounded, 'Pemberitahuan'),
                _MenuItem(Icons.shield_outlined, 'Buka Kemitraan'),
                _MenuItem(Icons.account_balance_outlined, 'Rekening & Metode Pembayaran'),
                _MenuItem(Icons.fingerprint, 'Keamanan & Biometrik Akun'),
              ]),
              const SizedBox(height: 24),

              _buildSectionTitle('Kepatuhan Syariah & Bantuan'),
              _buildMenuGroup([
                _MenuItem(Icons.favorite_border_rounded, 'Wishlist'),
                _MenuItem(Icons.support_agent_rounded, 'Pusat Bantuan'),
              ]),
              const SizedBox(height: 24),

              _buildLogoutButton(),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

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
          Stack(
            alignment: Alignment.center,
            children: [
              const Text(
                'Profil Pengguna',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () => _navigateTo('Edit Profil'),
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.edit_note_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const CircleAvatar(
            radius: 38,
            backgroundColor: Colors.white24,
            child: Icon(Icons.person, size: 42, color: Colors.white),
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
            style: const TextStyle(color: Colors.white60, fontSize: 12),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F0E8),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.account_circle_outlined, size: 14, color: darkGreen),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    'Akun Terdaftar',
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

  Widget _buildWalletCard() {
    final progress = _target > 0
        ? (_balance / _target).clamp(0.0, 1.0)
        : 0.0;
    final percent = (progress * 100).round();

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
                size: 16,
                color: Colors.white70,
              ),
              SizedBox(width: 6),
              Text(
                'Catatan Tabungan Kurban',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            _isLoading ? 'Memuat...' : _formatRupiah(_balance),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'Target: ${_formatRupiah(_target)} ($percent%)',
              style: const TextStyle(color: Colors.white, fontSize: 10),
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.15),
              valueColor: AlwaysStoppedAnimation<Color>(lightGreen),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  'Total catatan tabungan',
                  style: TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ),
              ElevatedButton.icon(
                onPressed: _openTabungan,
                icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                label: const Text('Lihat Tabungan'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: lightGreen,
                  foregroundColor: darkGreen,
                  elevation: 0,
                  textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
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

  Widget _buildMenuGroup(List<_MenuItem> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            _buildMenuTile(items[i]),
            if (i != items.length - 1)
              const Divider(height: 1, indent: 16, endIndent: 16),
          ],
        ],
      ),
    );
  }

  Widget _buildMenuTile(_MenuItem item) {
    return ListTile(
      onTap: () => _navigateTo(item.title),
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFFEEF0FB),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(item.icon, size: 20, color: darkGreen),
      ),
      title: Text(
        item.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      ),
      trailing: const Icon(Icons.chevron_right, size: 20),
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: _showLogoutDialog,
        icon: const Icon(Icons.logout_rounded, size: 18),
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

class _MenuItem {
  final IconData icon;
  final String title;

  const _MenuItem(this.icon, this.title);
}
