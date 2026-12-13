import 'package:flutter/material.dart';
import 'package:frontend_capston/features/notification/data/notification_store.dart';
import 'package:frontend_capston/services/calendar_notification_service.dart';

class KalenderPage extends StatefulWidget {
  const KalenderPage({super.key});

  @override
  State<KalenderPage> createState() => _KalenderPageState();
}

class _KalenderPageState extends State<KalenderPage> {
  static const Color _green = Color(0xFF006B3F);
  static const Color _darkGreen = Color(0xFF0F4C2C);
  static const Color _background = Color(0xFFF7F8F5);

  late int _month;
  late int _year;
  DateTime? _selectedDate;

  bool _isDateSelected(DateTime date) {
    return _selectedDate != null && _sameDate(date, _selectedDate!);
  }

  void _toggleDate(DateTime date) {
    setState(() {
      if (_isDateSelected(date)) {
        _selectedDate = null;
      } else {
        _selectedDate = date;
      }
    });
  }

  bool _isLoading = false;

  final List<String> _monthNames = const [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  // Data hari besar dimuat dari GET /islamic-events?year=...
  // Sumber tanggal adalah database tahunan yang dikurasi admin backend.
  final List<CalendarEvent> _events = [];

  @override
  void initState() {
    super.initState();

    final today = DateTime.now();
    _month = today.month;
    _year = today.year;
    // Tidak ada tanggal pilihan permanen saat halaman pertama dibuka.
    // Hari ini tetap ditandai dengan warna khusus pada grid.

    _loadCalendar();
  }

  Future<void> _loadCalendar() async {
    setState(() => _isLoading = true);

    try {
      // Data tanggal hari besar dikurasi di database backend per tahun.
      final rows = await CalendarNotificationService.getIslamicEvents(_year);
      final events = rows.map(CalendarEvent.fromJson).toList();
      if (mounted) {
        setState(() {
          _events
            ..clear()
            ..addAll(events);
        });
      }
    } catch (e) {
      // Jika API belum tersedia, kalender tetap tampil dan agenda lokal kosong.
      debugPrint('Gagal memuat kalender Islam: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  int get _daysInMonth => DateTime(_year, _month + 1, 0).day;

  int get _firstWeekday => DateTime(_year, _month, 1).weekday;

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  bool _sameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  CalendarEvent? _eventOn(DateTime date) {
    for (final event in _events) {
      if (_sameDate(event.masehiDate, date)) {
        return event;
      }
    }
    return null;
  }

  void _changeMonth(int offset) {
    setState(() {
      final next = DateTime(_year, _month + offset, 1);
      _month = next.month;
      _year = next.year;
      _selectedDate = null;
    });

    _loadCalendar();
  }

  Future<void> _showDateDialog(DateTime date) async {
    final event = _eventOn(date);
    final titleController = TextEditingController();
    final noteController = TextEditingController();

    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
          contentPadding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          title: Row(
            children: [
              const Icon(Icons.calendar_month_rounded, color: _green),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '${date.day} ${_monthNames[date.month - 1]} ${date.year}',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (event != null) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F2EB),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'HARI BESAR ISLAM',
                          style: TextStyle(
                            color: _green,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          event.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        if (event.description.isNotEmpty) ...[
                          const SizedBox(height: 5),
                          Text(
                            event.description,
                            style: const TextStyle(fontSize: 12, height: 1.5),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                ] else ...[
                  const Text(
                    'Tidak ada agenda hari besar pada tanggal ini.',
                    style: TextStyle(fontSize: 13),
                  ),
                  const SizedBox(height: 18),
                ],

                const Text(
                  'Buat Pengingat',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    hintText: 'Nama pengingat',
                    prefixIcon: const Icon(Icons.edit_calendar_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: noteController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'Catatan (opsional)',
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.all(12),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Pengingat akan ditampilkan pada kategori Info Ibadah.',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal', style: TextStyle(color: Colors.grey)),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: _green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () async {
                final title = titleController.text.trim();

                if (title.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Nama pengingat harus diisi.'),
                    ),
                  );
                  return;
                }

                final note = noteController.text.trim();

                final message = [
                  'Pengingat: $title',
                  'Tanggal: ${date.day} ${_monthNames[date.month - 1]} ${date.year}',
                  if (event != null) 'Agenda: ${event.title}',
                  if (note.isNotEmpty) 'Catatan: $note',
                ].join('\n');

                try {
                  await NotificationStore.instance.addCalendarReminder(
                    title: title,
                    message: message,
                    reminderDate: date,
                  );

                  if (!mounted || !dialogContext.mounted) return;

                  Navigator.pop(dialogContext);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Pengingat berhasil disimpan.'),
                    ),
                  );
                } catch (e) {
                  if (!mounted) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Gagal menyimpan pengingat: $e')),
                  );
                }
              },
              child: const Text(
                'Simpan',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );

    titleController.dispose();
    noteController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        title: const Text(
          'Kalender Ibadah',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: _darkGreen,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildIslamicHeader(),
            const SizedBox(height: 24),

            const Text(
              'Kalender Bulanan',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            _buildMonthNavigation(),
            const SizedBox(height: 14),

            if (_isLoading)
              const LinearProgressIndicator(
                color: _green,
                backgroundColor: Color(0xFFE6F2EB),
              ),

            const SizedBox(height: 14),

            _buildCalendarGrid(),

            const SizedBox(height: 24),
            _buildLegend(),

            const SizedBox(height: 25),
            _buildMonthlyEvents(),

            const SizedBox(height: 24),
            _buildReminderInfo(),

            const SizedBox(height: 24),
            _buildTipsCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildIslamicHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_green, _darkGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'KALENDER ISLAM',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            '${_today.day} ${_monthNames[_today.month - 1]} ${_today.year}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Kalender Masehi dan agenda hari besar Islam.',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 18),
          const Text(
            'Mari tingkatkan ibadah dan ketakwaan kepada Allah SWT.',
            style: TextStyle(color: Colors.white, fontSize: 13, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthNavigation() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () => _changeMonth(-1),
          icon: const Icon(Icons.chevron_left_rounded),
          color: _green,
        ),
        Text(
          '${_monthNames[_month - 1]} $_year',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        IconButton(
          onPressed: () => _changeMonth(1),
          icon: const Icon(Icons.chevron_right_rounded),
          color: _green,
        ),
      ],
    );
  }

  Widget _buildCalendarGrid() {
    const weekdays = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];

    final totalCells = ((_firstWeekday - 1 + _daysInMonth) / 7).ceil() * 7;

    return Column(
      children: [
        Row(
          children: weekdays.map((day) {
            return Expanded(
              child: Center(
                child: Text(
                  day,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: totalCells,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 7,
            crossAxisSpacing: 7,
          ),
          itemBuilder: (context, index) {
            final day = index - _firstWeekday + 2;

            if (day < 1 || day > _daysInMonth) {
              return const SizedBox();
            }

            final date = DateTime(_year, _month, day);
            final isToday = _sameDate(date, _today);
            final isSelected = _isDateSelected(date);
            final event = _eventOn(date);

            return GestureDetector(
              onTap: () {
                _toggleDate(date);
                _showDateDialog(date);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                decoration: BoxDecoration(
                  color: isSelected
                      ? _green
                      : isToday
                      ? const Color(0xFFD3EBDD)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: isToday && !isSelected
                      ? Border.all(color: _green, width: 1.5)
                      : null,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Text(
                      '$day',
                      style: TextStyle(
                        color: isSelected ? Colors.white : _darkGreen,
                        fontWeight: isToday || isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    if (event != null)
                      Positioned(
                        bottom: 5,
                        child: Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.white : _green,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildLegend() {
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      children: [
        _legendItem(const Color(0xFFD3EBDD), 'Hari ini'),
        _legendItem(_green, 'Tanggal dipilih'),
        _legendItem(Colors.orange, 'Hari besar Islam'),
      ],
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 10, color: Colors.black54),
        ),
      ],
    );
  }

  Widget _buildMonthlyEvents() {
    final monthlyEvents = _events.where((event) {
      return event.masehiDate.month == _month && event.masehiDate.year == _year;
    }).toList()..sort((a, b) => a.masehiDate.compareTo(b.masehiDate));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Hari Besar Islam Bulan Ini',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 14),
        if (monthlyEvents.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              'Belum ada data agenda untuk bulan ini. '
              'Agenda akan ditampilkan setelah data kalender tahunan tersedia.',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
                height: 1.5,
              ),
            ),
          )
        else
          ...monthlyEvents.map((event) {
            return Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F2EB),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.event_available_outlined,
                      color: _green,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${event.masehiDate.day} ${_monthNames[event.masehiDate.month - 1]}',
                          style: const TextStyle(
                            color: _green,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          event.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        if (event.description.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            event.description,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 11,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }

  Widget _buildReminderInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE6F2EB),
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Row(
        children: [
          Icon(Icons.notifications_active_outlined, color: _green, size: 25),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Buat pengingat dengan memilih salah satu tanggal pada kalender. '
              'Pengingat akan masuk ke kategori Info Ibadah.',
              style: TextStyle(fontSize: 12, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFECEEFF),
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Column(
        children: [
          Icon(Icons.menu_book_rounded, size: 35, color: _green),
          SizedBox(height: 10),
          Text(
            'Amalan dan Tips Sunnah',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Pelajari berbagai amalan sunnah untuk meningkatkan kualitas ibadah.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, height: 1.5),
          ),
        ],
      ),
    );
  }
}

class CalendarEvent {
  final DateTime masehiDate;
  final String title;
  final String description;

  const CalendarEvent({
    required this.masehiDate,
    required this.title,
    required this.description,
  });

  factory CalendarEvent.fromJson(Map<String, dynamic> json) {
    final rawDate = (json['gregorianDate'] ?? json['masehiDate'] ?? '')
        .toString();

    final datePart = rawDate.length >= 10 ? rawDate.substring(0, 10) : rawDate;

    final parts = datePart.split('-');

    final parsedDate = parts.length == 3
        ? DateTime(
            int.parse(parts[0]),
            int.parse(parts[1]),
            int.parse(parts[2]),
          )
        : DateTime.parse(rawDate);

    return CalendarEvent(
      masehiDate: parsedDate,
      title: (json['eventName'] ?? json['title'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
    );
  }
}
