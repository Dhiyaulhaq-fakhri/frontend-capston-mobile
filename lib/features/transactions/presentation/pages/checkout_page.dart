import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:frontend_capston/core/api_config.dart';
import 'package:frontend_capston/services/auth_service.dart';

class CheckoutQurbanPage extends StatefulWidget {
  final int livestockId;
  final Map<String, dynamic> livestock;

  const CheckoutQurbanPage({
    super.key,
    required this.livestockId,
    required this.livestock,
  });

  @override
  State<CheckoutQurbanPage> createState() => _CheckoutQurbanPageState();
}

class _CheckoutQurbanPageState extends State<CheckoutQurbanPage> {
  static const Color green = Color(0xFF07532F);
  static const Color mint = Color(0xFFB9F0C8);
  static const Color lavender = Color(0xFFF0F1FF);
  static const Color pageBg = Color(0xFFFAF8FD);
  static const Color ink = Color(0xFF202A3D);
  static const Color muted = Color(0xFF758078);

  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  bool _isSubmitting = false;
  bool _showAddressError = false;

  int get _animalPrice {
  final price = widget.livestock['price'];

  if (price == null) return 0;

  if (price is num) {
    return price.toInt();
  }

  return double.tryParse(price.toString())?.toInt() ?? 0;
}

  String get _animalName {
    return widget.livestock['title']?.toString() ??
        widget.livestock['name']?.toString() ??
        'Hewan Qurban';
  }

  String get _animalType {
    return widget.livestock['type']?.toString() ?? '-';
  }

  String get _animalBreed {
    return widget.livestock['breed']?.toString() ?? '-';
  }

  String get _animalWeight {
    final weight = widget.livestock['weightKg'];
    if (weight == null) return '-';
    return '$weight kg';
  }

  String get _animalAge {
    final age = widget.livestock['ageMonths'];
    if (age == null) return '-';

    final months = int.tryParse(age.toString()) ?? 0;
    final years = months ~/ 12;
    final remainingMonths = months % 12;

    if (years > 0 && remainingMonths > 0) {
      return '$years tahun $remainingMonths bulan';
    } else if (years > 0) {
      return '$years tahun';
    }

    return '$months bulan';
  }

  String get _sellerName {
  final seller = widget.livestock['seller'];

  if (seller is Map) {
    return seller['storeName']?.toString() ??
        seller['name']?.toString() ??
        seller['farmName']?.toString() ??
        'Peternak';
  }

  return 'Peternak';
}

  String get _location {
    return widget.livestock['location']?.toString() ??
        widget.livestock['city']?.toString() ??
        '-';
  }

  String? get _imageUrl {
    final images = widget.livestock['images'];

    if (images is List && images.isNotEmpty) {
      final firstImage = images.first;

      if (firstImage is String && firstImage.isNotEmpty) {
        return firstImage;
      }

      if (firstImage is Map) {
        final url = firstImage['url'] ??
            firstImage['imageUrl'] ??
            firstImage['image'];

        if (url != null && url.toString().isNotEmpty) {
          return url.toString();
        }
      }
    }

    final imageUrl = widget.livestock['imageUrl'] ??
        widget.livestock['image'];

    if (imageUrl != null && imageUrl.toString().isNotEmpty) {
      return imageUrl.toString();
    }

    return null;
  }

  @override
  void dispose() {
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String _rupiah(int value) {
    final digits = value.toString();
    final buffer = StringBuffer();

    for (int i = 0; i < digits.length; i++) {
      buffer.write(digits[i]);

      final remaining = digits.length - i - 1;

      if (remaining > 0 && remaining % 3 == 0) {
        buffer.write('.');
      }
    }

    return 'Rp ${buffer.toString()}';
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Future<void> _createOrder() async {
    FocusScope.of(context).unfocus();

    setState(() {
      _showAddressError = _addressController.text.trim().isEmpty;
    });

    if (_addressController.text.trim().isEmpty) {
      _showMessage('Alamat pengiriman wajib diisi.');
      return;
    }

    if (_isSubmitting) return;

    setState(() => _isSubmitting = true);

    try {
      final token = await AuthService.getToken();

      if (token == null || token.isEmpty) {
        throw Exception('Silakan login terlebih dahulu.');
      }

      final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/orders'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'items': [
            {
              'livestockId': widget.livestockId,
              'quantity': 1,
            },
          ],
          'shippingAddress': _addressController.text.trim(),
          'notes': _notesController.text.trim(),
        }),
      );

      Map<String, dynamic> responseBody;

      try {
        responseBody = jsonDecode(response.body);
      } catch (_) {
        throw Exception('Respons dari server tidak valid.');
      }

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = responseBody['data'];

        if (!mounted) return;

        final orderData = data is Map
            ? Map<String, dynamic>.from(data)
            : <String, dynamic>{};

        await _showSuccessDialog(orderData);
      } else {
        final message = responseBody['message'];

        if (message is List) {
          throw Exception(message.join('\n'));
        }

        throw Exception(
          message?.toString() ?? 'Gagal membuat pesanan.',
        );
      }
    } catch (e) {
      _showMessage(
        e.toString().replaceFirst('Exception: ', ''),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Future<void> _showSuccessDialog(
    Map<String, dynamic> orderData,
  ) async {
    final orderNumber = orderData['orderNumber']?.toString() ??
        orderData['orderCode']?.toString() ??
        orderData['id']?.toString() ??
        '-';

    final status = orderData['status']?.toString() ?? 'PENDING';

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          icon: const Icon(
            Icons.check_circle,
            color: green,
            size: 55,
          ),
          title: const Text(
            'Pesanan Berhasil Dibuat!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: green,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Pesanan Anda sudah tercatat di sistem. '
                'Silakan pantau status pesanan melalui halaman Pesanan.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: muted,
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: lavender,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Text(
                      'NOMOR PESANAN',
                      style: TextStyle(
                        color: muted,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      orderNumber,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: green,
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Divider(height: 1),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Status pesanan',
                            style: TextStyle(
                              color: muted,
                              fontSize: 11,
                            ),
                          ),
                        ),
                        Text(
                          status.toUpperCase(),
                          style: const TextStyle(
                            color: green,
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: green,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(dialogContext);
                  Navigator.pop(context, true);
                },
                child: const Text(
                  'Selesai',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBg,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          keyboardDismissBehavior:
              ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(),
                    const SizedBox(height: 18),
                    _stepIndicator(),
                    const SizedBox(height: 12),
                    _sectionTitle('Konfirmasi Pesanan'),
                    const SizedBox(height: 5),
                    const Text(
                      'Periksa hewan pilihan dan lengkapi alamat pengiriman.',
                      style: TextStyle(
                        color: muted,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _productCard(),
                    const SizedBox(height: 16),
                    _shippingCard(),
                    const SizedBox(height: 16),
                    _costCard(),
                    const SizedBox(height: 15),
                    _orderNotice(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _bottomBar(),
    );
  }

  Widget _header() {
    return Row(
      children: [
        _backButton(),
        const Spacer(),
        const Column(
          children: [
            Text(
              'Checkout',
              style: TextStyle(
                color: green,
                fontSize: 23,
                fontWeight: FontWeight.w900,
                height: 1.05,
              ),
            ),
            SizedBox(height: 3),
            Text(
              'Konfirmasi pesanan hewan pilihan Anda',
              style: TextStyle(
                color: green,
                fontSize: 9.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const Spacer(),
        const SizedBox(width: 42),
      ],
    );
  }

  Widget _backButton() {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: IconButton(
        tooltip: 'Kembali',
        onPressed: () => Navigator.maybePop(context),
        icon: const Icon(
          Icons.arrow_back,
          color: ink,
          size: 20,
        ),
      ),
    );
  }

  Widget _stepIndicator() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(
              Icons.circle,
              size: 8,
              color: Color(0xFFFFB34F),
            ),
            SizedBox(width: 6),
            Text(
              'KONFIRMASI PESANAN',
              style: TextStyle(
                color: Color(0xFF56615B),
                fontSize: 10,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: const LinearProgressIndicator(
            value: 1,
            minHeight: 6,
            backgroundColor: Color(0xFFE7E9EF),
            color: green,
          ),
        ),
      ],
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: ink,
        fontSize: 16,
        fontWeight: FontWeight.w900,
      ),
    );
  }

  Widget _whiteCard({
    required Widget child,
    EdgeInsets? padding,
  }) {
    return Container(
      width: double.infinity,
      padding: padding ?? const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1D3427).withOpacity(.035),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _productCard() {
    return _whiteCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  width: 100,
                  height: 100,
                  child: _imageUrl != null
                      ? Image.network(
                          _imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              _imagePlaceholder(),
                        )
                      : _imagePlaceholder(),
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.verified,
                          color: Color(0xFFFFB45D),
                          size: 13,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'HEWAN PILIHAN',
                          style: TextStyle(
                            color: green,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _animalName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: ink,
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 5),
                    _detailText('Jenis', _animalType),
                    const SizedBox(height: 3),
                    _detailText('Ras', _animalBreed),
                    const SizedBox(height: 3),
                    _detailText('Bobot', _animalWeight),
                    const SizedBox(height: 3),
                    _detailText('Usia', _animalAge),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 11,
            ),
            decoration: BoxDecoration(
              color: lavender,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Harga Hewan',
                    style: TextStyle(
                      color: muted,
                      fontSize: 11,
                    ),
                  ),
                ),
                Text(
                  _rupiah(_animalPrice),
                  style: const TextStyle(
                    color: green,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(
                Icons.storefront_outlined,
                color: green,
                size: 15,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  _sellerName,
                  style: const TextStyle(
                    color: ink,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Icon(
                Icons.location_on_outlined,
                color: green,
                size: 13,
              ),
              const SizedBox(width: 3),
              Flexible(
                child: Text(
                  _location,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 9,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      color: const Color(0xFFDCEBD8),
      child: const Icon(
        Icons.pets,
        color: green,
        size: 38,
      ),
    );
  }

  Widget _detailText(String label, String value) {
    return Text(
      '$label: $value',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        color: muted,
        fontSize: 9.5,
      ),
    );
  }

  Widget _cardHeading({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: mint,
          child: Icon(
            icon,
            color: green,
            size: 15,
          ),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: ink,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Color(0xFF65746B),
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _shippingCard() {
    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardHeading(
            icon: Icons.local_shipping_outlined,
            title: 'Alamat Pengiriman',
            subtitle: 'Masukkan alamat lengkap penerima hewan',
          ),
          const SizedBox(height: 13),
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Alamat Lengkap',
                  style: TextStyle(
                    color: ink,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                'Wajib diisi',
                style: TextStyle(
                  color: green,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _addressController,
            onChanged: (_) {
              if (_showAddressError) {
                setState(() => _showAddressError = false);
              }
            },
            minLines: 3,
            maxLines: 4,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              hintText:
                  'Contoh: Jl. Merdeka No. 10, RT 02/RW 03, Kecamatan, Kota...',
              errorText:
                  _showAddressError ? 'Alamat wajib diisi' : null,
              filled: true,
              fillColor: lavender,
              contentPadding: const EdgeInsets.all(12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: green,
                  width: 1,
                ),
              ),
            ),
            style: const TextStyle(
              color: ink,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 13),
          const Text(
            'Catatan untuk Peternak',
            style: TextStyle(
              color: ink,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _notesController,
            minLines: 2,
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              hintText:
                  'Contoh: Mohon hubungi saya sebelum hewan dikirim.',
              filled: true,
              fillColor: lavender,
              contentPadding: const EdgeInsets.all(12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: green,
                  width: 1,
                ),
              ),
            ),
            style: const TextStyle(
              color: ink,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _costCard() {
    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Rincian Pesanan',
            style: TextStyle(
              color: ink,
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 13),
          _costRow(
            'Harga hewan',
            _rupiah(_animalPrice),
          ),
          const SizedBox(height: 9),
          _costRow(
            'Jumlah',
            '1 ekor',
          ),
          const SizedBox(height: 11),
          const Divider(height: 1),
          const SizedBox(height: 11),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 11,
            ),
            decoration: BoxDecoration(
              color: lavender,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Estimasi Harga',
                        style: TextStyle(
                          color: Color(0xFF596A60),
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Total akhir dihitung oleh server',
                        style: TextStyle(
                          color: muted,
                          fontSize: 8,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  _rupiah(_animalPrice),
                  style: const TextStyle(
                    color: green,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _costRow(String label, String value) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              color: Color(0xFF58645D),
              fontSize: 10,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: ink,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _orderNotice() {
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: const Color(0xFFE9F3EC),
        borderRadius: BorderRadius.circular(13),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: green,
            child: Icon(
              Icons.info_outline,
              color: Colors.white,
              size: 17,
            ),
          ),
          SizedBox(width: 9),
          Expanded(
            child: Text(
              'Pesanan akan dibuat dengan status menunggu (PENDING). '
              'Pembayaran belum dilakukan pada tahap ini. '
              'Anda dapat memantau pesanan melalui halaman Pesanan.',
              style: TextStyle(
                color: Color(0xFF52645A),
                fontSize: 10,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomBar() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 11, 16, 12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.07),
              blurRadius: 12,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'HARGA HEWAN',
                    style: TextStyle(
                      color: Color(0xFF65746B),
                      fontSize: 8.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    _rupiah(_animalPrice),
                    style: const TextStyle(
                      color: green,
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton.icon(
              onPressed: _isSubmitting ? null : _createOrder,
              style: ElevatedButton.styleFrom(
                backgroundColor: green,
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.grey,
                elevation: 2,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              icon: _isSubmitting
                  ? const SizedBox(
                      width: 15,
                      height: 15,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(
                      Icons.shopping_bag_outlined,
                      size: 15,
                    ),
              label: Text(
                _isSubmitting ? 'Memproses...' : 'Buat Pesanan',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}