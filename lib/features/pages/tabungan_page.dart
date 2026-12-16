
// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:frontend_capston/services/savings_service.dart';

class TabunganPage extends StatefulWidget {
  const TabunganPage({super.key});

  @override
  State<TabunganPage> createState() => _TabunganPageState();
}

class _TabunganPageState extends State<TabunganPage> {
  // Warna
  final Color primaryGreen = const Color(0xFF0F5D3B);
  final Color lightGreenBg = const Color(0xFFE8F5E9);
  final Color orangeAccent = const Color(0xFFF57C00);
  final Color bgColor = const Color(0xFFF8F9FA);

  // State tabungan
  bool _isLoadingTabungan = true;
  bool _isGoalCompleted = false;
  bool _hasSaving = false;
  bool _isSubmitting = false;

  int? _savingId;

  double _totalTabungan = 0;
  double _targetTabungan = 0;

  int _targetDurasiHari = 90;
  int _durasiDraft = 90;
  int _selectedTempoIndex = 0;

  DateTime _targetDate = DateTime.now().add(
    const Duration(days: 90),
  );

  final List<Map<String, dynamic>> _catatanTabungan = [];

  // Controller
  final TextEditingController _setorController = TextEditingController();
  final TextEditingController _catatanController = TextEditingController();
  final TextEditingController _targetController = TextEditingController();
  final TextEditingController _tarikController = TextEditingController();
  final TextEditingController _alasanTarikController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadTabungan();
  }

  @override
  void dispose() {
    _setorController.dispose();
    _catatanController.dispose();
    _targetController.dispose();
    _tarikController.dispose();
    _alasanTarikController.dispose();
    super.dispose();
  }

  // =========================================================
  // MEMUAT DATA DARI BACKEND
  // =========================================================

  Future<void> _loadTabungan() async {
    try {
      final data = await SavingsService.getMySaving();

      if (!mounted) return;

      setState(() {
        _catatanTabungan.clear();

        if (data == null) {
          _hasSaving = false;
          _isGoalCompleted = false;
          _savingId = null;

          _totalTabungan = 0;
          _targetTabungan = 0;
          _targetDurasiHari = 90;

          _targetDate = DateTime.now().add(
            const Duration(days: 90),
          );
        } else {
          _hasSaving = true;

          _savingId = int.tryParse(
            data['id'].toString(),
          );

          _targetTabungan = double.tryParse(
                data['targetAmount'].toString(),
              ) ??
              0;

          _totalTabungan = double.tryParse(
                data['currentBalance'].toString(),
              ) ??
              0;

          _isGoalCompleted = data['status'] == 'completed';

          _targetDate = DateTime.tryParse(
                data['targetDate'].toString(),
              ) ??
              DateTime.now().add(
                const Duration(days: 90),
              );

          final sisaHari = DateUtils.dateOnly(_targetDate)
              .difference(DateUtils.dateOnly(DateTime.now()))
              .inDays;

          _targetDurasiHari = sisaHari > 0 ? sisaHari : 1;

          final transactions = data['transactions'];

          if (transactions is List) {
            for (final item in transactions) {
              if (item is Map) {
                _catatanTabungan.add({
                  'amount': double.tryParse(
                        item['amount'].toString(),
                      ) ??
                      0,
                  'type': item['type']?.toString() ?? 'deposit',
                  'note': item['note']?.toString() ??
                      'Catatan tabungan',
                  'date': item['transactionDate']?.toString(),
                });
              }
            }
          }
        }

        _isLoadingTabungan = false;
      });
    } catch (e) {
      debugPrint('Gagal memuat tabungan: $e');

      if (!mounted) return;

      setState(() {
        _isLoadingTabungan = false;
      });

      _showPesan('Gagal mengambil data tabungan: $e');
    }
  }

  // =========================================================
  // HELPER
  // =========================================================

  String _formatRupiah(double value) {
    return 'Rp ${value.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        )}';
  }

  String _formatTanggalApi(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }

  String _formatTanggalTampilan(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  double get _sisaTarget {
    return (_targetTabungan - _totalTabungan)
        .clamp(0, double.infinity)
        .toDouble();
  }

  double get _persentase {
    if (_targetTabungan <= 0) return 0;

    final percent = (_totalTabungan / _targetTabungan) * 100;

    return percent.clamp(0, 100).toDouble();
  }

  bool get _targetTercapai {
    return _hasSaving && _totalTabungan >= _targetTabungan;
  }

  int get _periodeMingguan {
    return (_targetDurasiHari / 7).ceil();
  }

  int get _periodeBulanan {
    return (_targetDurasiHari / 30).ceil();
  }

  double get _kebutuhanHarian {
    if (_targetDurasiHari <= 0) return 0;

    return (_sisaTarget / _targetDurasiHari).ceilToDouble();
  }

  double get _kebutuhanMingguan {
    if (_periodeMingguan <= 0) return 0;

    return (_sisaTarget / _periodeMingguan).ceilToDouble();
  }

  double get _kebutuhanBulanan {
    if (_periodeBulanan <= 0) return 0;

    return (_sisaTarget / _periodeBulanan).ceilToDouble();
  }

  DateTime get _tanggalTarget => _targetDate;

  // Dropdown hanya menyediakan kelipatan 30 hari.
  int _durasiDropdown(int hari) {
    final hasil = ((hari / 30).ceil() * 30);

    return hasil.clamp(30, 360);
  }

  void _showPesan(String pesan) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(pesan)),
    );
  }

  // =========================================================
  // BUILD HALAMAN
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_back,
              color: Colors.black,
              size: 20,
            ),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: [
            Text(
              'Tabungan',
              style: TextStyle(
                color: primaryGreen,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const Text(
              'Tabungan kurban anda untuk menjelang Idul Adha',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
      body: _isLoadingTabungan
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : RefreshIndicator(
              onRefresh: _loadTabungan,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBannerInfo(),
                    const SizedBox(height: 16),
                    _buildCardTabungan(),
                    const SizedBox(height: 24),
                    _buildSimulasiTabungan(),
                    const SizedBox(height: 24),
                    _buildCatatanTabungan(),
                    const SizedBox(height: 24),
                    _buildJaminanSyariah(),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
    );
  }

  // =========================================================
  // BANNER INFORMASI
  // =========================================================

  Widget _buildBannerInfo() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: lightGreenBg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            Icons.verified_user,
            color: primaryGreen,
            size: 18,
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Catatan tabungan kurban Anda',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          const Icon(
            Icons.info_outline,
            size: 16,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }

  // =========================================================
  // CARD UTAMA TABUNGAN
  // =========================================================

  Widget _buildCardTabungan() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: primaryGreen,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  'CELENGAN KURBAN TERKUMPUL',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E885A),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  !_hasSaving
                      ? 'Belum ada target'
                      : _isGoalCompleted
                          ? 'Selesai'
                          : 'Target $_targetDurasiHari hari',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            _formatRupiah(_totalTabungan),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            _hasSaving
                ? 'Target: ${_formatRupiah(_targetTabungan)}'
                : 'Buat target untuk mulai menabung',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
          if (_hasSaving) ...[
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_persentase.toStringAsFixed(0)}% Tercapai',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Kurang ${_formatRupiah(_sisaTarget)}',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 7),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: _persentase / 100,
                backgroundColor: Colors.white24,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Colors.orangeAccent,
                ),
                minHeight: 10,
              ),
            ),
          ],
          const SizedBox(height: 20),

          // Target sudah selesai.
          if (_isGoalCompleted) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.check_circle,
                    color: Colors.green,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Target Tabungan Selesai',
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isSubmitting
                    ? null
                    : _showDialogUbahTarget,
                icon: const Icon(Icons.add),
                label: const Text('Buat Target Baru'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: primaryGreen,
                ),
              ),
            ),
          ]

          // Belum mempunyai target.
          else if (!_hasSaving) ...[
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isSubmitting
                    ? null
                    : _showDialogUbahTarget,
                icon: const Icon(Icons.flag_outlined),
                label: const Text('Buat Target Tabungan'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: primaryGreen,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                ),
              ),
            ),
          ]

          // Target masih aktif.
          else ...[
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isSubmitting
                        ? null
                        : _showDialogSetor,
                    icon: const Icon(
                      Icons.add_circle_outline,
                      size: 18,
                    ),
                    label: const Text(
                      'Catat Tabungan',
                      style: TextStyle(fontSize: 11),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: orangeAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _isSubmitting
                        ? null
                        : _showDialogUbahTarget,
                    icon: const Icon(
                      Icons.edit,
                      size: 16,
                    ),
                    label: const Text(
                      'Ubah Target',
                      style: TextStyle(fontSize: 11),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(
                        color: Colors.white70,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (_targetTercapai)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _isSubmitting
                      ? null
                      : _selesaikanTarget,
                  icon: const Icon(
                    Icons.check_circle_outline,
                  ),
                  label: const Text('Selesaikan Target'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: primaryGreen,
                  ),
                ),
              )
            else
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _isSubmitting
                      ? null
                      : _showDialogTarikDarurat,
                  icon: const Icon(
                    Icons.emergency_outlined,
                  ),
                  label: const Text('Tarik Darurat'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(
                      color: Colors.white70,
                    ),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }

  // =========================================================
  // SIMULASI TABUNGAN
  // =========================================================

  Widget _buildSimulasiTabungan() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Simulasi Target Tabungan',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Rencanakan tabungan sesuai target kurban Anda.',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'PILIH TEMPO SETORAN',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildTempoButton(
                    'Harian',
                    _formatRupiah(_kebutuhanHarian),
                    0,
                  ),
                  const SizedBox(width: 8),
                  _buildTempoButton(
                    'Mingguan',
                    _formatRupiah(_kebutuhanMingguan),
                    1,
                  ),
                  const SizedBox(width: 8),
                  _buildTempoButton(
                    'Bulanan',
                    _formatRupiah(_kebutuhanBulanan),
                    2,
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F7F2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.calendar_month,
                      color: primaryGreen,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _teksSimulasi(),
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 11,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _teksSimulasi() {
    if (!_hasSaving) {
      return 'Buat target tabungan terlebih dahulu untuk melihat '
          'estimasi setoran harian, mingguan, dan bulanan.';
    }

    if (_isGoalCompleted || _targetTercapai) {
      return 'Target tabungan sudah tercapai. '
          'Kamu dapat menyelesaikan target tabungan sekarang.';
    }

    String nominal;
    String periode;

    if (_selectedTempoIndex == 0) {
      nominal = _formatRupiah(_kebutuhanHarian);
      periode = '/hari';
    } else if (_selectedTempoIndex == 1) {
      nominal = _formatRupiah(_kebutuhanMingguan);
      periode = '/minggu';
    } else {
      nominal = _formatRupiah(_kebutuhanBulanan);
      periode = '/bulan';
    }

    return 'Untuk mencapai target dalam $_targetDurasiHari hari, '
        'kamu perlu menabung $nominal$periode. '
        'Estimasi selesai pada '
        '${_formatTanggalTampilan(_tanggalTarget)}.';
  }

  Widget _buildTempoButton(
    String label,
    String value,
    int index,
  ) {
    final isSelected = _selectedTempoIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTempoIndex = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? primaryGreen
                : const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 5),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  value,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =========================================================
  // RIWAYAT TABUNGAN
  // =========================================================

  Widget _buildCatatanTabungan() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Riwayat Catatan Tabungan',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 10),
        if (_catatanTabungan.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.receipt_long_outlined,
                  size: 32,
                  color: Colors.grey,
                ),
                SizedBox(height: 8),
                Text(
                  'Belum ada catatan tabungan',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          )
        else
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: _catatanTabungan.map((record) {
                final amount =
                    (record['amount'] as num?)?.toDouble() ?? 0;

                final isWithdrawal =
                    record['type'] == 'withdrawal';

                final note = record['note']?.toString() ??
                    'Catatan tabungan';

                final date = DateTime.tryParse(
                  record['date']?.toString() ?? '',
                );

                return ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: isWithdrawal
                          ? const Color(0xFFFFEBEE)
                          : lightGreenBg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      isWithdrawal
                          ? Icons.money_off
                          : Icons.savings_outlined,
                      color: isWithdrawal ? Colors.red : primaryGreen,
                    ),
                  ),
                  title: Text(
                    note,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    date == null
                        ? '-'
                        : _formatTanggalTampilan(date.toLocal()),
                    style: const TextStyle(fontSize: 10),
                  ),
                  trailing: Text(
                    '${isWithdrawal ? '-' : '+'} '
                    '${_formatRupiah(amount.abs())}',
                    style: TextStyle(
                      color: isWithdrawal ? Colors.red : primaryGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }

  // =========================================================
  // INFORMASI TABUNGAN
  // =========================================================

  Widget _buildJaminanSyariah() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Informasi Tabungan',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              _buildGuaranteeItem(
                icon: Icons.lock_outline,
                title: 'Catatan Tabungan',
                desc:
                    'Data target, saldo, dan riwayat transaksi tersimpan '
                    'di database dan terhubung dengan akun pengguna.',
              ),
              const SizedBox(height: 16),
              _buildGuaranteeItem(
                icon: Icons.pets,
                title: 'Persiapan Hewan Kurban',
                desc:
                    'Gunakan simulasi ini untuk merencanakan nominal '
                    'tabungan sebelum membeli hewan kurban.',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGuaranteeItem({
    required IconData icon,
    required String title,
    required String desc,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: lightGreenBg,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: primaryGreen,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                desc,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 11,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // =========================================================
  // DIALOG SETOR TABUNGAN
  // =========================================================

  void _showDialogSetor() {
    if (!_hasSaving || _savingId == null || _isGoalCompleted) {
      _showPesan('Tabungan aktif tidak ditemukan.');
      return;
    }

    _setorController.clear();
    _catatanController.clear();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Catat Tabungan',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Masukkan nominal tabungan:',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _setorController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  prefixText: 'Rp ',
                  hintText: 'Contoh: 500000',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _catatanController,
                decoration: InputDecoration(
                  hintText: 'Keterangan tabungan',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: _isSubmitting
                  ? null
                  : () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: _isSubmitting
                  ? null
                  : () async {
                      final input = _setorController.text.replaceAll(
                        RegExp(r'[^0-9]'),
                        '',
                      );

                      final nominal = double.tryParse(input) ?? 0;

                      if (nominal < 1000) {
                        _showPesan('Minimal setoran adalah Rp1.000.');
                        return;
                      }

                      setState(() {
                        _isSubmitting = true;
                      });

                      try {
                        await SavingsService.addTransaction(
                          savingId: _savingId!,
                          type: 'deposit',
                          amount: nominal,
                          note: _catatanController.text.trim().isEmpty
                              ? 'Setoran tabungan'
                              : _catatanController.text.trim(),
                        );

                        await _loadTabungan();

                        if (!mounted) return;

                        Navigator.pop(dialogContext);
                        _showPesan('Setoran berhasil disimpan.');
                      } catch (e) {
                        _showPesan('Gagal menyimpan setoran: $e');
                      } finally {
                        if (mounted) {
                          setState(() {
                            _isSubmitting = false;
                          });
                        }
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryGreen,
              ),
              child: const Text(
                'Simpan',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  // =========================================================
  // DIALOG BUAT / UBAH TARGET
  // =========================================================

  void _showDialogUbahTarget() {
    final isUpdate = _hasSaving && !_isGoalCompleted && _savingId != null;

    _targetController.text = _targetTabungan > 0
        ? _targetTabungan.toStringAsFixed(0)
        : '3500000';

    _durasiDraft = _durasiDropdown(
      _hasSaving && !_isGoalCompleted ? _targetDurasiHari : 90,
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final tanggalEstimasi = DateTime.now().add(
              Duration(days: _durasiDraft),
            );

            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Text(
                isUpdate ? 'Ubah Target Tabungan' : 'Buat Target Tabungan',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Target nominal tabungan:',
                    style: TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _targetController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      prefixText: 'Rp ',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Target waktu menabung:',
                    style: TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<int>(
                    value: _durasiDraft,
                    isExpanded: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    items: List.generate(12, (index) {
                      final hari = (index + 1) * 30;

                      return DropdownMenuItem<int>(
                        value: hari,
                        child: Text(
                          '$hari hari (${hari ~/ 30} bulan)',
                        ),
                      );
                    }),
                    onChanged: (value) {
                      if (value != null) {
                        setDialogState(() {
                          _durasiDraft = value;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Estimasi selesai: '
                    '${_formatTanggalTampilan(tanggalEstimasi)}',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: _isSubmitting
                      ? null
                      : () => Navigator.pop(dialogContext),
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  onPressed: _isSubmitting
                      ? null
                      : () async {
                          final input = _targetController.text.replaceAll(
                            RegExp(r'[^0-9]'),
                            '',
                          );

                          final newTarget = double.tryParse(input) ?? 0;

                          if (newTarget < 1000) {
                            _showPesan('Target minimal Rp1.000.');
                            return;
                          }

                          if (isUpdate && newTarget < _totalTabungan) {
                            _showPesan(
                              'Target tidak boleh lebih kecil '
                              'dari saldo saat ini.',
                            );
                            return;
                          }

                          final tanggalTarget = DateTime.now().add(
                            Duration(days: _durasiDraft),
                          );

                          setState(() {
                            _isSubmitting = true;
                          });

                          try {
                            if (isUpdate) {
                              await SavingsService.updateSaving(
                                savingId: _savingId!,
                                targetAmount: newTarget,
                                targetDate: _formatTanggalApi(
                                  tanggalTarget,
                                ),
                              );
                            } else {
                              await SavingsService.createSaving(
                                targetAmount: newTarget,
                                targetDate: _formatTanggalApi(
                                  tanggalTarget,
                                ),
                              );
                            }

                            await _loadTabungan();

                            if (!mounted) return;

                            Navigator.pop(dialogContext);

                            _showPesan(
                              isUpdate
                                  ? 'Target berhasil diperbarui.'
                                  : 'Target tabungan berhasil dibuat.',
                            );
                          } catch (e) {
                            _showPesan('Gagal menyimpan target: $e');
                          } finally {
                            if (mounted) {
                              setState(() {
                                _isSubmitting = false;
                              });
                            }
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryGreen,
                  ),
                  child: const Text(
                    'Simpan',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // =========================================================
  // DIALOG TARIK DARURAT
  // =========================================================

  void _showDialogTarikDarurat() {
    if (!_hasSaving || _savingId == null || _isGoalCompleted) {
      _showPesan('Tabungan aktif tidak ditemukan.');
      return;
    }

    _tarikController.clear();
    _alasanTarikController.clear();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Tarik Darurat',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Saldo tersedia: ${_formatRupiah(_totalTabungan)}',
                style: const TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _tarikController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  prefixText: 'Rp ',
                  hintText: 'Nominal penarikan',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _alasanTarikController,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: 'Alasan penarikan darurat',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: _isSubmitting
                  ? null
                  : () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: _isSubmitting
                  ? null
                  : () async {
                      final input = _tarikController.text.replaceAll(
                        RegExp(r'[^0-9]'),
                        '',
                      );

                      final nominal = double.tryParse(input) ?? 0;
                      final alasan = _alasanTarikController.text.trim();

                      if (_targetTercapai) {
                        _showPesan('Target sudah tercapai.');
                        return;
                      }

                      if (nominal < 1000) {
                        _showPesan(
                          'Minimal penarikan adalah Rp1.000.',
                        );
                        return;
                      }

                      if (nominal > _totalTabungan) {
                        _showPesan(
                          'Nominal melebihi saldo tabungan.',
                        );
                        return;
                      }

                      if (alasan.isEmpty) {
                        _showPesan('Masukkan alasan penarikan.');
                        return;
                      }

                      setState(() {
                        _isSubmitting = true;
                      });

                      try {
                        await SavingsService.addTransaction(
                          savingId: _savingId!,
                          type: 'withdrawal',
                          amount: nominal,
                          note: alasan,
                        );

                        await _loadTabungan();

                        if (!mounted) return;

                        Navigator.pop(dialogContext);
                        _showPesan('Penarikan berhasil disimpan.');
                      } catch (e) {
                        _showPesan('Gagal melakukan penarikan: $e');
                      } finally {
                        if (mounted) {
                          setState(() {
                            _isSubmitting = false;
                          });
                        }
                      }
                    },
              child: const Text(
                'Tarik',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  // =========================================================
  // SELESAIKAN TARGET
  // =========================================================

  Future<void> _selesaikanTarget() async {
    if (!_targetTercapai || _isGoalCompleted || _savingId == null) {
      return;
    }

    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Selesaikan Target?'),
          content: const Text(
            'Target tabungan sudah tercapai. '
            'Apakah kamu ingin menandai target ini sebagai selesai?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Belum'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Ya, Selesaikan'),
            ),
          ],
        );
      },
    );

    if (confirm != true || !mounted) return;

    setState(() {
      _isSubmitting = true;
    });

    try {
      await SavingsService.completeSaving(
        savingId: _savingId!,
      );

      await _loadTabungan();

      if (!mounted) return;

      _showPesan('Target tabungan berhasil diselesaikan.');
    } catch (e) {
      _showPesan('Gagal menyelesaikan target: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }
}
