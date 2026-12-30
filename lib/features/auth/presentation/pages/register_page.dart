// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:frontend_capston/features/auth/presentation/pages/login_page.dart';
import 'package:frontend_capston/services/auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // Controller untuk menangkap input user nanti
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // State untuk checkbox dan visibility password
  bool _isAgreed = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;

  // Warna Utama
  final Color primaryGreen = const Color(0xFF1B5E20);

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _openLegalPage(String type) {
    final isTerms = type == 'terms';

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LegalDocumentPage(
          title: isTerms ? 'Syarat & Ketentuan' : 'Kebijakan Privasi',
          sections: isTerms ? _termsSections : _privacySections,
        ),
      ),
    );
  }

  Future<void> _handleRegister() async {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    // Validasi input kosong.
    if (name.isEmpty ||
        phone.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      _showMessage('Semua kolom wajib diisi.');
      return;
    }

    // Validasi email.
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

    if (!emailRegex.hasMatch(email)) {
      _showMessage('Format email tidak valid.');
      return;
    }

    // Validasi nomor HP.
    final phoneNumber = phone.replaceAll(RegExp(r'[^0-9]'), '');

    if (phoneNumber.length < 9 || phoneNumber.length > 13) {
      _showMessage('Nomor HP tidak valid.');
      return;
    }

    // Validasi password.
    if (password.length < 8) {
      _showMessage('Kata sandi minimal 8 karakter.');
      return;
    }

    if (password != confirmPassword) {
      _showMessage('Konfirmasi kata sandi tidak sama.');
      return;
    }

    if (!_isAgreed) {
      _showMessage('Silakan setujui syarat dan ketentuan.');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final result = await AuthService.register(
        name: name,
        email: email,
        password: password,
        confirmPassword: confirmPassword,
        phone: '+62$phoneNumber',
      );

      if (!mounted) return;

      _showMessage(result['message'] ?? 'Registrasi berhasil!');

      // Token dan user sudah disimpan oleh AuthService.
      // Sementara arahkan pengguna ke halaman login.
      await Future.delayed(const Duration(milliseconds: 700));

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    } catch (e) {
      if (!mounted) return;

      _showMessage(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Karena background sudah kamu siapkan, kita asumsikan ada di asset.
      // Ganti 'assets/background_qurban.jpg' dengan path gambar kamu.
      // Jika belum ada, kamu bisa ganti dengan Container(color: Colors.grey) sementara.
      body: Stack(
        children: [
          // 1. BACKGROUND
          Positioned.fill(
            child: Image.asset(
              'resources/bg_auth.png', // <-- GANTI PATH INI
              fit: BoxFit.cover,
              // Jika error karena asset belum ada, pakai ini sementara:
              // errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey[800]),
            ),
          ),

          // Opsional: Overlay gelap agar teks form lebih terbaca
          Positioned.fill(
            child: Container(color: Colors.black.withValues(alpha: 0.2)),
          ),

          // 2. FORM CONTAINER (Efek Kaca / Glassmorphism)
          // --- GANTI SELURUH BAGIAN SafeArea MENJADI INI ---
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 40,
                ),
                child: Stack(
                  clipBehavior: Clip
                      .none, // Penting: agar logo bisa keluar dari batas Stack
                  alignment: Alignment.center,
                  children: [
                    // 1. KOTAK UTAMA (CARD KACA)
                    // Kita beri margin top 30 agar ada ruang untuk logo di atasnya
                    Container(
                      margin: const EdgeInsets.only(top: 50),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(40),
                        child: Container(
                          // Background transparan sebagai pengganti efek blur.
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.90),
                            borderRadius: BorderRadius.circular(40),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.4),
                            ),
                          ),
                          child: Container(
                            // Padding atas 70 agar teks "Buat Akun Baru" turun dan tidak tertutup logo
                            padding: const EdgeInsets.fromLTRB(24, 40, 24, 30),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.85),
                              borderRadius: BorderRadius.circular(40),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.4),
                              ),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // --- JUDUL ---
                                const Text(
                                  "Buat Akun Baru",
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2C3E50),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  "Bergabung di ekosistem jual beli & rawat ternak amanah berstandar syariah",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                  ),
                                ),
                                const SizedBox(height: 24),

                                // --- FORM INPUT ---
                                _buildLabel("Nama Lengkap"),
                                _buildTextField(
                                  hint: "Contoh: Muhammad Ihrash Syahid",
                                  icon: Icons.person_outline,
                                  controller: _nameController,
                                ),
                                const SizedBox(height: 16),

                                _buildLabel("Nomor WhatsApp / HP"),
                                Row(
                                  children: [
                                    Container(
                                      height: 50,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Row(
                                        children: [
                                          Text(
                                            "🇮🇩",
                                            style: TextStyle(fontSize: 16),
                                          ),
                                          SizedBox(width: 4),
                                          Text(
                                            "+62",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: _buildTextField(
                                        hint: "812-3456-7890",
                                        icon: null,
                                        controller: _phoneController,
                                        keyboardType: TextInputType.phone,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                _buildLabel("Alamat Email"),
                                _buildTextField(
                                  hint: "nama@email.com",
                                  icon: Icons.alternate_email,
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                ),
                                const SizedBox(height: 16),

                                _buildLabel("Kata Sandi"),
                                _buildTextField(
                                  keyName: "password_field",
                                  hint: "Minimal 8 karakter unik",
                                  icon: Icons.lock_outline,
                                  controller: _passwordController,
                                  isPassword: true,
                                  obscureText: _obscurePassword,
                                  onToggleVisibility: () {
                                    setState(
                                      () =>
                                          _obscurePassword = !_obscurePassword,
                                    );
                                  },
                                ),
                                const SizedBox(height: 16),

                                _buildLabel("Konfirmasi Kata Sandi"),
                                _buildTextField(
                                  keyName: "confirm_password_field",
                                  hint: "Ulangi kata sandi",
                                  icon: Icons.shield_outlined,
                                  controller: _confirmPasswordController,
                                  isPassword: true,
                                  obscureText: _obscureConfirmPassword,
                                  onToggleVisibility: () {
                                    setState(
                                      () => _obscureConfirmPassword =
                                          !_obscureConfirmPassword,
                                    );
                                  },
                                ),
                                const SizedBox(height: 16),

                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: Checkbox(
                                        value: _isAgreed,
                                        activeColor: primaryGreen,
                                        side: const BorderSide(
                                          color: Colors.grey,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                        ),
                                        onChanged: (value) {
                                          setState(() {
                                            _isAgreed = value ?? false;
                                          });
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Wrap(
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          const Text(
                                            'Saya telah membaca dan menyetujui ',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.black87,
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () =>
                                                _openLegalPage('terms'),
                                            child: Text(
                                              'Syarat & Ketentuan',
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: primaryGreen,
                                                fontWeight: FontWeight.bold,
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                            ),
                                          ),
                                          const Text(
                                            ' serta ',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.black87,
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () =>
                                                _openLegalPage('privacy'),
                                            child: Text(
                                              'Kebijakan Privasi',
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: primaryGreen,
                                                fontWeight: FontWeight.bold,
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                            ),
                                          ),
                                          const Text(
                                            ' Qurbankan.',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.black87,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 24),

                                // --- TOMBOL DAFTAR ---
                                SizedBox(
                                  width: double.infinity,
                                  height: 50,
                                  child: ElevatedButton(
                                    onPressed: (_isLoading || !_isAgreed)
                                        ? null
                                        : _handleRegister,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: primaryGreen,
                                      disabledBackgroundColor: primaryGreen
                                          .withValues(alpha: 0.6),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: _isLoading
                                        ? const SizedBox(
                                            width: 22,
                                            height: 22,
                                            child: CircularProgressIndicator(
                                              color: Colors.white,
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : const Text(
                                            "Daftar Akun Sekarang",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                          ),
                                  ),
                                ),

                                const SizedBox(height: 24),

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text(
                                      "Sudah punya akun? ",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.black54,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        // Arahkan kembali ke halaman Login
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const LoginPage(),
                                          ),
                                        );
                                      },
                                      child: Text(
                                        "Masuk di sini",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: primaryGreen,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // 2. LOGO QURBANKAN (DIPOSISIKAN DI ATAS KOTAK KACA)
                    // Karena kita pakai Stack, kita bisa atur posisinya dengan Positioned
                    Positioned(
                      top: 0, // Nempel di paling atas Stack
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.eco, color: primaryGreen, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              "QURBANKAN",
                              style: TextStyle(
                                color: primaryGreen,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET HELPER ---

  // Label di atas input
  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 6.0, left: 4.0),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2C3E50),
          ),
        ),
      ),
    );
  }

  // TextField Custom
  Widget _buildTextField({
    required String hint,
    IconData? icon,
    required TextEditingController controller,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onToggleVisibility,
    TextInputType keyboardType = TextInputType.text,
    String? keyName, // Tambahkan parameter keyName
  }) {
    return TextField(
      key: ValueKey(keyName ?? hint), // Gunakan ValueKey agar state stabil
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(fontSize: 13, color: Colors.grey.shade400),
        prefixIcon: icon != null
            ? Icon(icon, color: primaryGreen, size: 20)
            : null,
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  obscureText
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: Colors.grey.shade500,
                  size: 20,
                ),
                onPressed: onToggleVisibility,
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none, // Hilangkan garis border bawaan
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: primaryGreen,
            width: 1.5,
          ), // Garis hijau saat fokus
        ),
      ),
    );
  }

  final List<Map<String, String>> _termsSections = [
    {
      'title': '1. Ketentuan Umum',
      'body': 'Selamat datang di Qurbankan. Dengan membuat akun dan menggunakan aplikasi, pengguna dianggap telah membaca dan memahami ketentuan penggunaan layanan ini.',
    },
    {
      'title': '2. Pendaftaran Akun',
      'body': 'Pengguna wajib memberikan nama, nomor telepon, dan alamat email yang benar dan masih aktif. Pengguna bertanggung jawab menjaga kerahasiaan kata sandi dan keamanan akunnya.',
    },
    {
      'title': '3. Penggunaan Layanan',
      'body': 'Qurbankan menyediakan layanan informasi, edukasi, dan fasilitas terkait jual beli serta pengelolaan ternak. Pengguna wajib menggunakan layanan secara bertanggung jawab dan tidak menyalahgunakan fasilitas aplikasi.',
    },
    {
      'title': '4. Informasi Produk dan Harga',
      'body': 'Informasi hewan, harga, dan estimasi yang ditampilkan dapat berubah. Estimasi harga bukan jaminan harga transaksi. Pengguna disarankan melakukan pemeriksaan dan konfirmasi kepada pihak terkait sebelum melakukan transaksi.',
    },
    {
      'title': '5. Transaksi dan Akad',
      'body': 'Ketentuan transaksi, pembayaran, pembagian kepemilikan, serta akad syariah harus mengikuti informasi dan kesepakatan yang ditampilkan sebelum pengguna menyetujui transaksi. Pengguna berhak membaca dan memahami ketentuan tersebut terlebih dahulu.',
    },
    {
      'title': '6. Tanggung Jawab Pengguna',
      'body': 'Pengguna dilarang memberikan informasi palsu, melakukan penipuan, menyalahgunakan akun, atau melakukan tindakan yang merugikan pengguna lain maupun pengelola aplikasi.',
    },
    {
      'title': '7. Perubahan Ketentuan',
      'body': 'Pengelola dapat memperbarui Syarat dan Ketentuan apabila diperlukan. Perubahan akan diinformasikan melalui aplikasi atau kanal komunikasi resmi.',
    },
    {
      'title': '8. Persetujuan',
      'body': 'Dengan mencentang persetujuan saat pendaftaran, pengguna menyatakan telah membaca, memahami, dan menyetujui Syarat dan Ketentuan ini.',
    },
  ];

  final List<Map<String, String>> _privacySections = [
    {
      'title': '1. Informasi yang Dikumpulkan',
      'body': 'Qurbankan dapat mengumpulkan informasi yang diberikan saat pendaftaran, seperti nama lengkap, nomor telepon, alamat email, dan informasi lain yang diperlukan untuk menggunakan layanan.',
    },
    {
      'title': '2. Penggunaan Informasi',
      'body': 'Informasi digunakan untuk membuat dan mengelola akun, melakukan autentikasi, menyediakan layanan aplikasi, memberikan pemberitahuan terkait layanan, serta membantu menjaga keamanan akun.',
    },
    {
      'title': '3. Perlindungan Data',
      'body': 'Pengelola berupaya melindungi informasi pengguna melalui langkah-langkah keamanan yang sesuai. Kata sandi harus diproses dan disimpan secara aman oleh sistem backend, bukan dalam bentuk teks biasa.',
    },
    {
      'title': '4. Pembagian Informasi',
      'body': 'Informasi pengguna tidak boleh dibagikan sembarangan. Informasi hanya dapat diproses atau dibagikan kepada pihak yang mendukung penyelenggaraan layanan, berdasarkan persetujuan pengguna, atau apabila diwajibkan oleh ketentuan hukum.',
    },
    {
      'title': '5. Penyimpanan Data',
      'body': 'Informasi disimpan selama diperlukan untuk menyediakan layanan dan memenuhi kewajiban yang berlaku. Pengelola akan melakukan penanganan data sesuai kebijakan penyimpanan dan penghapusan data yang berlaku.',
    },
    {
      'title': '6. Hak Pengguna',
      'body': 'Pengguna dapat meminta informasi mengenai data pribadinya, melakukan koreksi terhadap informasi yang tidak tepat, atau mengajukan permintaan terkait pengelolaan datanya melalui kanal resmi pengelola.',
    },
    {
      'title': '7. Perubahan Kebijakan',
      'body': 'Kebijakan Privasi dapat diperbarui sesuai perkembangan layanan dan ketentuan yang berlaku. Pengguna dianjurkan membaca kembali kebijakan ini apabila terdapat perubahan.',
    },
  ];
}
class LegalDocumentPage extends StatelessWidget {
  final String title;
  final List<Map<String, String>> sections;

  const LegalDocumentPage({
    super.key,
    required this.title,
    required this.sections,
  });

  static const Color primaryGreen = Color(0xFF1B5E20);
  static const Color backgroundColor = Color(0xFFF5F8F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: primaryGreen,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: primaryGreen,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: primaryGreen,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  color: Colors.white,
                  size: 32,
                ),
                SizedBox(height: 12),
                Text(
                  'Qurbankan',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Mohon baca informasi berikut dengan saksama sebelum menggunakan layanan kami.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ...sections.map((section) {
            return Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    section['title']!,
                    style: const TextStyle(
                      color: primaryGreen,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    section['body']!,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF444444),
                      height: 1.7,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 10),
          SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Kembali ke Pendaftaran',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}