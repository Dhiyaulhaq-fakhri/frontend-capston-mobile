// // ignore_for_file: deprecated_member_use

// import 'package:flutter/material.dart';
// import 'package:frontend_capston/features/information/presentation/pages/edukasi_page.dart';
// import 'package:frontend_capston/features/information/presentation/pages/kalender_page.dart';
// import 'package:frontend_capston/features/auth/presentation/pages/login_page.dart';
// import 'package:frontend_capston/features/finance/presentation/pages/qurvest_page.dart';
// import 'package:frontend_capston/features/information/presentation/pages/trendharga_page.dart';

// import 'dart:async';

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   final Color primaryGreen = const Color(0xFF006B3F); // Hijau Terang
//   final Color lightGreen = const Color(
//     0xFFC8F5D2,
//   ); // Hijau Muda untuk background
//   final Color darkGreen = const Color(0xFF003822); // Hijau Tua untuk list

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: lightGreen,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // --- HEADER (HIJAU) ---
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: primaryGreen,
//                   borderRadius: const BorderRadius.only(
//                     bottomLeft: Radius.circular(24),
//                     bottomRight: Radius.circular(24),
//                   ),
//                 ),
//                 child: Column(
//                   children: [
//                     // 1. Profil & Logout
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         // --- BUNGKUS BAGIAN PROFIL DENGAN GESTUREDETECTOR ---
//                         GestureDetector(
//                           onTap: () {
//                             // Navigasi ke halaman Login
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => const LoginPage(),
//                               ),
//                             );
//                           },
//                           // Agar efek klik terasa
//                           child: Row(
//                             children: [
//                               // --- BAGIAN YANG DIUBAH ---
//                               ClipOval(
//                                 child: Container(
//                                   width: 20, // Sesuaikan ukuran logo
//                                   height: 20,
//                                   color: Colors.white, // Opsional: background putih agar logo kontras
//                                   padding: const EdgeInsets.all(
//                                     4,
//                                   ), // Jarak antara logo dan ujung lingkaran
//                                   child: Image.asset(
//                                     'resources/Icon 1.png', // <-- GANTI DENGAN PATH LOGO KAMU
//                                     fit: BoxFit
//                                         .contain, // Agar logo tidak gepeng
//                                   ),
//                                 ),
//                               ),
//                               // ---------------------------

//                               const SizedBox(width: 12),
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: const [
//                                   Text(
//                                     "Selamat Datang",
//                                     style: TextStyle(
//                                       color: Colors.white70,
//                                       fontSize: 12,
//                                     ),
//                                   ),
//                                   Text(
//                                     "Muhammad Ihrash Syahid",
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.bold,
//                                       fontSize: 14,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                         // -----------------------------------------------------

//                         // Ikon Logout (Bisa juga dibuat interaktif nanti)
//                         const Icon(Icons.logout, color: Colors.white),
//                       ],
//                     ),

//                     // --- UBAH ANGKA DI SINI ---
//                     // Dari 20 menjadi 30 atau 40 agar jaraknya lebih lega
//                     const SizedBox(height: 32),
//                     // --------------------------

//                     // 2. Banner Promo
//                     Container(
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(16),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withValues(alpha: 0.1),
//                             blurRadius: 8,
//                             offset: const Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       child: ClipRRect(
//                         borderRadius: BorderRadius.circular(16),
//                         child: Image.asset(
//                           'resources/Iklan 4.jpg', // Sesuaikan path
//                           fit: BoxFit.fitWidth, // <-- Kunci utamanya di sini
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 16),

//               _buildCountdownCard(),

//               // --- SEARCH BAR ---
//               Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const TextField(
//                     decoration: InputDecoration(
//                       hintText: "Cari hewan Qurban yang anda inginkan?",
//                       hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
//                       prefixIcon: Icon(Icons.search, color: Colors.grey),
//                       border: InputBorder.none,
//                       contentPadding: EdgeInsets.symmetric(vertical: 14),
//                     ),
//                   ),
//                 ),
//               ),

//               // --- MENU ICON (QURVEST, EDUKASI, DLL) ---
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     // Tambahkan context di awal
//                     _buildMenuIcon(
//                       context,
//                       Icons.trending_up,
//                       "Qurvest",
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => const QurvestPage(),
//                           ),
//                         );
//                       },
//                     ),

//                     _buildMenuIcon(
//                       context,
//                       Icons.menu_book,
//                       "Edukasi",
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => const EdukasiPage(),
//                           ),
//                         );
//                       },
//                     ),

//                     _buildMenuIcon(
//                       context,
//                       Icons.calendar_month,
//                       "Kalender",
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => const KalenderPage(),
//                           ),
//                         );
//                       },
//                     ),

//                     _buildMenuIcon(
//                       context, // <-- Tambahkan context di sini juga
//                       Icons.monetization_on,
//                       "Trendharga",
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => const TrendhargaPage(),
//                           ),
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 16),

//               // --- LIST VERTIKAL (CARI KAMBING, DLL) ---
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                 child: Column(
//                   children: [
//                     _buildListCard(
//                       "Cari Kambing?",
//                       "Pilihan ideal untuk ibadah akikah maupun kurban individu.",
//                       "resources/kambing 1.png",
//                     ),
//                     const SizedBox(height: 12),

//                     _buildListCard(
//                       "Cari Domba?",
//                       "Temukan domba berkualitas untuk kebutuhan kurban.",
//                       "resources/domba 1.png",
//                     ),
//                     const SizedBox(height: 12),

//                     _buildListCard(
//                       "Cari Sapi?",
//                       "Pilihan sapi terbaik untuk kurban bersama keluarga.",
//                       "resources/sapi 1.png",
//                     ),
//                     const SizedBox(height: 12),

//                     _buildListCard(
//                       "Cari Kerbau?",
//                       "Temukan kerbau pilihan untuk kebutuhan ibadah kurban.",
//                       "resources/kerbau 1.png",
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 30), // Spasi bawah
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // --- WIDGET CUSTOM ---

//   Widget _buildMenuIcon(
//     BuildContext context,
//     IconData icon,
//     String label, {
//     VoidCallback? onTap,
//   }) {
//     return GestureDetector(
//       onTap:
//           onTap ??
//           () {
//             // Sekarang 'context' sudah dikenali
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text("Fitur $label segera hadir!")),
//             );
//           },
//       child: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: primaryGreen,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Icon(icon, color: Colors.white, size: 24),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             label,
//             style: const TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.bold,
//               color: Colors.black87,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildListCard(String title, String description, String imagePath) {
//     return Container(
//       height: 70,
//       decoration: BoxDecoration(
//         color: darkGreen,
//         borderRadius: BorderRadius.circular(10),
//       ),
//       clipBehavior: Clip.antiAlias,
//       child: Row(
//         children: [
//           // Gambar sebelah kiri
//           // Gambar sebelah kiri
//           Padding(
//             padding: const EdgeInsets.only(left: 2),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(6),
//               child: Image.asset(
//                 imagePath,
//                 width: 120,
//                 height: 84,
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),


//           // Judul dan deskripsi
//           Expanded(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 3),
//                 Text(
//                   description,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(color: Colors.white70, fontSize: 9),
//                 ),
//               ],
//             ),
//           ),

//           // Icon sebelah kanan
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: Transform.rotate(
//               angle: 0.785398,
//               child: Container(
//                 width: 18,
//                 height: 18,
//                 color: Colors.white,
//                 child: Transform.rotate(
//                   angle: -0.785398,
//                   child: Icon(
//                     Icons.arrow_forward_ios,
//                     color: darkGreen,
//                     size: 11,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // --- WIDGET COUNTDOWN IDUL ADHA ---

//   Widget _buildCountdownCard() {
//     return StreamBuilder<int>(
//       stream: Stream.periodic(const Duration(seconds: 1), (count) => count),
//       initialData: 0,
//       builder: (context, snapshot) {
//         // Menghitung sisa waktu menuju Idul Adha
//         final targetDate = DateTime(2027, 5, 17);
//         final difference = targetDate.difference(DateTime.now());

//         final remaining = difference.isNegative ? Duration.zero : difference;

//         return Container(
//           margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [primaryGreen, darkGreen],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: darkGreen.withOpacity(0.15),
//                 blurRadius: 8,
//                 offset: const Offset(0, 3),
//               ),
//             ],
//           ),
//           child: Column(
//             children: [
//               // Baris 1: Teks & Tombol Panah
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Expanded(
//                     child: Row(
//                       children: [
//                         Icon(
//                           Icons.nights_stay_outlined,
//                           color: Color(0xFFE5C47E),
//                           size: 18,
//                         ),
//                         SizedBox(width: 8),
//                         Flexible(
//                           child: Text(
//                             "Idul Adha sudah semakin dekat!",
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 13,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.all(6),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.15),
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.arrow_forward_ios,
//                       color: Colors.white,
//                       size: 12,
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 16),

//               // Baris 2: Gambar Sapi & Kotak Angka
//               Row(
//                 children: [
//                   Image.asset(
//                     'resources/coutdown 1.png',
//                     width: 60,
//                     height: 60,
//                     fit: BoxFit.contain,
//                   ),

//                   const SizedBox(width: 10),

//                   Expanded(
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         _buildTimeBox("${remaining.inDays}", "Hari"),
//                         _buildTimeBox("${remaining.inHours % 24}", "Jam"),
//                         _buildTimeBox("${remaining.inMinutes % 60}", "Menit"),
//                         _buildTimeBox("${remaining.inSeconds % 60}", "Detik"),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   // Helper untuk Kotak Angka

//   Widget _buildTimeBox(String value, String label) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.12),
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(
//           color: const Color(0xFFE5C47E).withOpacity(0.35),
//           width: 0.8,
//         ),
//       ),
//       child: Column(
//         children: [
//           Text(
//             value,
//             style: const TextStyle(
//               color: Color(0xFFFFD98E),
//               fontWeight: FontWeight.bold,
//               fontSize: 16,
//             ),
//           ),
//           Text(
//             label,
//             style: const TextStyle(color: Colors.white70, fontSize: 10),
//           ),
//         ],
//       ),
//     );
//   }
// }
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:frontend_capston/features/information/presentation/pages/edukasi_page.dart';
import 'package:frontend_capston/features/information/presentation/pages/kalender_page.dart';
import 'package:frontend_capston/features/auth/presentation/pages/login_page.dart';
import 'package:frontend_capston/features/finance/presentation/pages/qurvest_page.dart';
import 'package:frontend_capston/features/information/presentation/pages/trendharga_page.dart';
import 'package:frontend_capston/services/auth_service.dart';
import 'package:frontend_capston/features/notification/presentation/pages/notifikasi_page.dart';

import 'dart:async';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _userName = 'Pengguna';

  @override
  void initState() {
    super.initState();
    _loadLoggedInUser();
  }

  // Mengambil nama pengguna yang disimpan saat login.
  Future<void> _loadLoggedInUser() async {
    // TODO(API): Jika profil nanti diambil dari endpoint /users/me,
    // perbarui sumber data nama pengguna di fungsi ini.
    final user = await AuthService.getUser();
    if (!mounted) return;

    setState(() {
      final name = user?['name']?.toString().trim();
      _userName = (name == null || name.isEmpty) ? 'Pengguna' : name;
    });
  }

  Future<void> _openNotifications() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NotifikasiPage(
          onOpenOrder: (orderId) {
            // TODO(NAV): Ganti dengan navigasi ke halaman detail pesanan
            // setelah OrderDetailPage tersedia dan menerima orderId.
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Detail pesanan ID $orderId belum dihubungkan.')),
            );
          },
        ),
      ),
    );
  }

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        content: const Text('Kamu harus login kembali untuk menggunakan aplikasi.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Color(0xFF006B3F)),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    await AuthService.logout();
    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  final Color primaryGreen = const Color(0xFF006B3F); // Hijau Terang
  final Color lightGreen = const Color(
    0xFFC8F5D2,
  ); // Hijau Muda untuk background
  final Color darkGreen = const Color(0xFF003822); // Hijau Tua untuk list

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGreen,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- HEADER (HIJAU) ---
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
                    // 1. Profil, Notifikasi, dan Logout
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
                                style: TextStyle(color: Colors.white70, fontSize: 12),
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
                        IconButton(
                          tooltip: 'Notifikasi',
                          onPressed: _openNotifications,
                          icon: const Icon(Icons.notifications_none_rounded, color: Colors.white),
                        ),
                        IconButton(
                          tooltip: 'Keluar',
                          onPressed: _logout,
                          icon: const Icon(Icons.logout_rounded, color: Colors.white),
                        ),
                      ],
                    ),

                    // --- UBAH ANGKA DI SINI ---
                    // Dari 20 menjadi 30 atau 40 agar jaraknya lebih lega
                    const SizedBox(height: 32),
                    // --------------------------

                    // 2. Banner Promo
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          'resources/Iklan 4.jpg', // Sesuaikan path
                          fit: BoxFit.fitWidth, // <-- Kunci utamanya di sini
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              _buildCountdownCard(),

              // --- SEARCH BAR ---
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: "Cari hewan Qurban yang anda inginkan?",
                      hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
                      prefixIcon: Icon(Icons.search, color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ),

              // --- MENU ICON (QURVEST, EDUKASI, DLL) ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // Tambahkan context di awal
                    _buildMenuIcon(
                      context,
                      Icons.trending_up,
                      "Qurvest",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const QurvestPage(),
                          ),
                        );
                      },
                    ),

                    _buildMenuIcon(
                      context,
                      Icons.menu_book,
                      "Edukasi",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const EdukasiPage(),
                          ),
                        );
                      },
                    ),

                    _buildMenuIcon(
                      context,
                      Icons.calendar_month,
                      "Kalender",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const KalenderPage(),
                          ),
                        );
                      },
                    ),

                    _buildMenuIcon(
                      context, // <-- Tambahkan context di sini juga
                      Icons.monetization_on,
                      "Trendharga",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const TrendhargaPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // --- LIST VERTIKAL (CARI KAMBING, DLL) ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    _buildListCard(
                      "Cari Kambing?",
                      "Pilihan ideal untuk ibadah akikah maupun kurban individu.",
                      "resources/kambing 1.png",
                    ),
                    const SizedBox(height: 12),

                    _buildListCard(
                      "Cari Domba?",
                      "Temukan domba berkualitas untuk kebutuhan kurban.",
                      "resources/domba 1.png",
                    ),
                    const SizedBox(height: 12),

                    _buildListCard(
                      "Cari Sapi?",
                      "Pilihan sapi terbaik untuk kurban bersama keluarga.",
                      "resources/sapi 1.png",
                    ),
                    const SizedBox(height: 12),

                    _buildListCard(
                      "Cari Kerbau?",
                      "Temukan kerbau pilihan untuk kebutuhan ibadah kurban.",
                      "resources/kerbau 1.png",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30), // Spasi bawah
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET CUSTOM ---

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
            // Sekarang 'context' sudah dikenali
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Fitur $label segera hadir!")),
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

  Widget _buildListCard(String title, String description, String imagePath) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: darkGreen,
        borderRadius: BorderRadius.circular(10),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          // Gambar sebelah kiri
          // Gambar sebelah kiri
          Padding(
            padding: const EdgeInsets.only(left: 2),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                imagePath,
                width: 120,
                height: 84,
                fit: BoxFit.cover,
              ),
            ),
          ),


          // Judul dan deskripsi
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 9),
                ),
              ],
            ),
          ),

          // Icon sebelah kanan
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Transform.rotate(
              angle: 0.785398,
              child: Container(
                width: 18,
                height: 18,
                color: Colors.white,
                child: Transform.rotate(
                  angle: -0.785398,
                  child: Icon(
                    Icons.arrow_forward_ios,
                    color: darkGreen,
                    size: 11,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET COUNTDOWN IDUL ADHA ---

  Widget _buildCountdownCard() {
    return StreamBuilder<int>(
      stream: Stream.periodic(const Duration(seconds: 1), (count) => count),
      initialData: 0,
      builder: (context, snapshot) {
        // Menghitung sisa waktu menuju Idul Adha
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
              // Baris 1: Teks & Tombol Panah
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Row(
                      children: [
                        Icon(
                          Icons.nights_stay_outlined,
                          color: Color(0xFFE5C47E),
                          size: 18,
                        ),
                        SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            "Idul Adha sudah semakin dekat!",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                      size: 12,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Baris 2: Gambar Sapi & Kotak Angka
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
                        _buildTimeBox("${remaining.inDays}", "Hari"),
                        _buildTimeBox("${remaining.inHours % 24}", "Jam"),
                        _buildTimeBox("${remaining.inMinutes % 60}", "Menit"),
                        _buildTimeBox("${remaining.inSeconds % 60}", "Detik"),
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

  // Helper untuk Kotak Angka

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
