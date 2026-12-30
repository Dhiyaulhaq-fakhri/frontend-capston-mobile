import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:google_sign_in_web/web_only.dart' as google_web;

import 'package:frontend_capston/app/main_screen.dart';
import 'package:frontend_capston/core/api_config.dart';
import 'package:frontend_capston/features/auth/presentation/pages/register_page.dart';
import 'package:frontend_capston/services/auth_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controller
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Warna utama
  final Color primaryGreen = const Color(0xFF1B5E20);

  // State login biasa
  bool _obscurePassword = true;
  bool _isLoading = false;

  // State Google Sign-In
  bool _googleReady = false;
  bool _isGoogleLoading = false;
  bool _googleInitFailed = false;

  StreamSubscription<GoogleSignInAuthenticationEvent>?
      _googleSubscription;

  @override
  void initState() {
    super.initState();
    _initializeGoogleSignIn();
  }

  // =========================================================
  // GOOGLE SIGN IN INITIALIZATION
  // =========================================================

  Future<void> _initializeGoogleSignIn() async {
    try {
      await GoogleSignIn.instance.initialize(
        clientId: ApiConfig.googleClientId,
      );

      _googleSubscription =
          GoogleSignIn.instance.authenticationEvents.listen(
        (event) {
          if (event is GoogleSignInAuthenticationEventSignIn) {
            _handleGoogleLogin(event.user);
          }
        },
        onError: (error) {
          if (!mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Google Sign-In error: $error'),
              backgroundColor: Colors.red,
            ),
          );
        },
      );

      if (mounted) {
        setState(() {
          _googleReady = true;
          _googleInitFailed = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _googleReady = false;
        _googleInitFailed = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menginisialisasi Google: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // =========================================================
  // GOOGLE LOGIN
  // =========================================================

  Future<void> _handleGoogleLogin(
    GoogleSignInAccount account,
  ) async {
    if (_isGoogleLoading) return;

    setState(() {
      _isGoogleLoading = true;
    });

    try {
      // Ambil ID Token dari akun Google
      final authentication = account.authentication;
      final idToken = authentication.idToken;

      if (idToken == null || idToken.isEmpty) {
        throw Exception('Google ID Token tidak ditemukan.');
      }

      // Kirim ID Token ke backend
      await AuthService.loginWithGoogle(
        idToken: idToken,
      );

      if (!mounted) return;

      // Login berhasil, masuk halaman utama
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const MainScreen(),
        ),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst('Exception: ', ''),
          ),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isGoogleLoading = false;
        });
      }
    }
  }

  // =========================================================
  // LOGIN BIASA
  // =========================================================

  Future<void> _login() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email dan kata sandi wajib diisi.'),
        ),
      );
      return;
    }

    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await AuthService.login(
        email: email,
        password: password,
      );

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const MainScreen(),
        ),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst('Exception: ', ''),
          ),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // =========================================================
  // DISPOSE
  // =========================================================

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _googleSubscription?.cancel();

    super.dispose();
  }

  // =========================================================
  // BUILD UI
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Image.asset(
              'resources/bg_auth.png',
              fit: BoxFit.cover,
            ),
          ),

          // Overlay background
          Positioned.fill(
            child: Container(
              color: Colors.black.withValues(alpha: 0.2),
            ),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 40,
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    // =================================================
                    // LOGIN CARD
                    // =================================================

                    Container(
                      margin: const EdgeInsets.only(top: 50),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(40),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(
                            sigmaX: 10,
                            sigmaY: 10,
                          ),
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(
                              24,
                              70,
                              24,
                              30,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(
                                alpha: 0.85,
                              ),
                              borderRadius: BorderRadius.circular(40),
                              border: Border.all(
                                color: Colors.white.withValues(
                                  alpha: 0.4,
                                ),
                              ),
                            ),

                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Judul
                                const Text(
                                  'Masuk',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2C3E50),
                                  ),
                                ),

                                const SizedBox(height: 8),

                                const Text(
                                  'Masuk untuk mencoba lebih banyak fitur menarik dan solutif',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                  ),
                                ),

                                const SizedBox(height: 24),

                                // =================================================
                                // EMAIL
                                // =================================================

                                _buildLabel('Email / Nomor HP'),

                                _buildTextField(
                                  hint: 'nama@email.com',
                                  icon: Icons.alternate_email,
                                  controller: _emailController,
                                  keyboardType:
                                      TextInputType.emailAddress,
                                ),

                                const SizedBox(height: 20),

                                // =================================================
                                // PASSWORD
                                // =================================================

                                _buildLabel('Kata Sandi'),

                                _buildTextField(
                                  keyName: 'login_password_field',
                                  hint: 'Minimal 8 karakter unik',
                                  icon: Icons.lock_outline,
                                  controller: _passwordController,
                                  isPassword: true,
                                  obscureText: _obscurePassword,
                                  onToggleVisibility: () {
                                    setState(() {
                                      _obscurePassword =
                                          !_obscurePassword;
                                    });
                                  },
                                ),

                                const SizedBox(height: 24),

                                // =================================================
                                // LOGIN BUTTON
                                // =================================================

                                SizedBox(
                                  width: double.infinity,
                                  height: 50,
                                  child: ElevatedButton(
                                    onPressed:
                                        _isLoading ? null : _login,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: primaryGreen,
                                      disabledBackgroundColor:
                                          primaryGreen.withValues(
                                        alpha: 0.6,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: _isLoading
                                        ? const SizedBox(
                                            width: 22,
                                            height: 22,
                                            child:
                                                CircularProgressIndicator(
                                              color: Colors.white,
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : const Text(
                                            'Masuk',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight:
                                                  FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
                                  ),
                                ),

                                const SizedBox(height: 20),

                                // =================================================
                                // DIVIDER GOOGLE
                                // =================================================

                                Row(
                                  children: [
                                    Expanded(
                                      child: Divider(
                                        color: Colors.grey.shade400,
                                      ),
                                    ),

                                    Padding(
                                      padding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      child: Text(
                                        'atau masuk dengan',
                                        style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),

                                    Expanded(
                                      child: Divider(
                                        color: Colors.grey.shade400,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 16),

                                // =================================================
                                // GOOGLE SIGN IN BUTTON
                                // =================================================

                                if (_googleReady)
                                  IgnorePointer(
                                    ignoring: _isGoogleLoading,
                                    child: SizedBox(
                                      width: double.infinity,
                                      height: 44,
                                      child: google_web.renderButton(
                                        configuration:
                                            google_web
                                                .GSIButtonConfiguration(
                                          type: google_web
                                              .GSIButtonType.standard,
                                          theme: google_web
                                              .GSIButtonTheme.outline,
                                          size: google_web
                                              .GSIButtonSize.large,
                                          text: google_web
                                              .GSIButtonText.continueWith,
                                          shape: google_web
                                              .GSIButtonShape
                                              .rectangular,
                                          logoAlignment: google_web
                                              .GSIButtonLogoAlignment
                                              .center,
                                          minimumWidth: 300,
                                          locale: 'id',
                                        ),
                                      ),
                                    ),
                                  )
                                else if (_googleInitFailed)
                                  SizedBox(
                                    width: double.infinity,
                                    height: 44,
                                    child: OutlinedButton.icon(
                                      onPressed:
                                          _initializeGoogleSignIn,
                                      icon: const Icon(
                                        Icons.refresh,
                                        size: 20,
                                      ),
                                      label: const Text(
                                        'Coba hubungkan Google lagi',
                                        style: TextStyle(fontSize: 12),
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor:
                                            Colors.black87,
                                        side: BorderSide(
                                          color: Colors.grey.shade400,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(6),
                                        ),
                                      ),
                                    ),
                                  )
                                else
                                  const SizedBox(
                                    height: 44,
                                    child: Center(
                                      child:
                                          CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    ),
                                  ),

                                // Loading Google
                                if (_isGoogleLoading) ...[
                                  const SizedBox(height: 10),
                                  const Text(
                                    'Menghubungkan akun Google...',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],

                                const SizedBox(height: 20),

                                // =================================================
                                // REGISTER
                                // =================================================

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    const Text(
                                      'Belum punya akun? ',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.black54,
                                      ),
                                    ),

                                    GestureDetector(
                                      onTap: () {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const RegisterPage(),
                                          ),
                                        );
                                      },
                                      child: Text(
                                        'Daftar di sini',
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

                    // =================================================
                    // LOGO QURBANKAN
                    // =================================================

                    Positioned(
                      top: 0,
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
                              color: Colors.black.withValues(
                                alpha: 0.1,
                              ),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.eco,
                              color: primaryGreen,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'QURBANKAN',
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

  // =========================================================
  // LABEL TEXT FIELD
  // =========================================================

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(
          bottom: 6,
          left: 4,
        ),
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

  // =========================================================
  // TEXT FIELD
  // =========================================================

  Widget _buildTextField({
    required String hint,
    IconData? icon,
    required TextEditingController controller,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onToggleVisibility,
    TextInputType keyboardType = TextInputType.text,
    String? keyName,
  }) {
    return TextField(
      key: ValueKey(keyName ?? hint),
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: const TextStyle(
        fontSize: 14,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          fontSize: 13,
          color: Colors.grey.shade400,
        ),

        prefixIcon: icon != null
            ? Icon(
                icon,
                color: primaryGreen,
                size: 20,
              )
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
          borderSide: BorderSide.none,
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
          ),
        ),
      ),
    );
  }
}