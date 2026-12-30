
import 'package:flutter/material.dart';
import 'package:frontend_capston/features/auth/presentation/pages/login_page.dart';
import '../services/auth_service.dart';

class AuthGuard {
  static Future<bool> requireLogin(BuildContext context) async {
    final token = await AuthService.getToken();

    if (token != null && token.isNotEmpty) {
      return true;
    }

    if (!context.mounted) return false;

    final shouldLogin = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Login Terlebih Dahulu',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            'Fitur ini hanya dapat digunakan oleh pengguna yang sudah login. Apakah Anda ingin login sekarang?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text(
                'Tidak',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF006B3F),
                foregroundColor: Colors.white,
              ),
              child: const Text('Ya'),
            ),
          ],
        );
      },
    );

    if (shouldLogin != true || !context.mounted) {
      return false;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginPage(),
      ),
    );

    return false;
  }
}
