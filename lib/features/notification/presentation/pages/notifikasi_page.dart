// ignore_for_file: unnecessary_underscores

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:frontend_capston/features/notification/data/notification_store.dart';
import 'package:frontend_capston/services/calendar_notification_service.dart';

class NotifikasiPage extends StatefulWidget {
  final ValueChanged<int>? onOpenOrder;

  const NotifikasiPage({
    super.key,
    this.onOpenOrder,
  });

  @override
  State<NotifikasiPage> createState() => _NotifikasiPageState();
}
class _NotifikasiPageState extends State<NotifikasiPage> with WidgetsBindingObserver {
  static const Color _green = Color(0xFF175C3B);
  static const Color _dark = Color(0xFF202A25);
  static const Color _background = Color(0xFFF7F8FC);

  NotificationFilter _selectedFilter = NotificationFilter.semua;
  Timer? _refreshTimer;
  bool _isLoadingNotifications = false;

  // PREVIEW MODE: contoh data lokal agar halaman dapat diuji sebelum backend siap.
  // TODO(API): Ganti data awal ini dengan hasil NotificationService.getNotifications().
  final List<AppNotification> _notifications = [
    AppNotification(
      id: 'notif-001',
      category: NotificationCategory.transaksi,
      action: NotificationAction.orderDetail,
      title: 'Driver Menuju Lokasi Anda',
      message: 'Pesanan #ORD-99214-QRN (Sapi Simental 420 kg) sedang dikirim oleh Pak Asep Mulyana. Siapkan QR Scan saat tiba.',
      timeLabel: '10 menit yang lalu',
      createdAt: DateTime(2026, 12, 11, 13, 20),
      icon: Icons.local_shipping_outlined,
      iconColor: _green,
      iconBackground: const Color(0xFFDDF4E5),
      orderId: 1,
      orderNumber: 'ORD-99214-QRN',
    ),
    AppNotification(
      id: 'notif-002',
      category: NotificationCategory.promo,
      action: NotificationAction.information,
      title: 'Promo Early-Bird Kurban 2025!',
      message: 'Dapatkan diskon hingga Rp500.000 untuk pemesanan Sapi Patungan 1/7 sebelum akhir bulan.',
      timeLabel: '2 jam yang lalu',
      createdAt: DateTime(2026, 12, 11, 11, 35),
      icon: Icons.sell_outlined,
      iconColor: const Color(0xFF8A4B12),
      iconBackground: const Color(0xFFFFE5C7),
    ),
    AppNotification(
      id: 'notif-003',
      category: NotificationCategory.transaksi,
      action: NotificationAction.information,
      title: 'Pesan Baru dari Berkah Farm Jonggol',
      message: 'H. Ridwan mengirimkan penawaran resmi khusus dan dokumen SKKH terbaru untuk Anda.',
      timeLabel: '4 jam yang lalu',
      createdAt: DateTime(2026, 12, 11, 9, 30),
      icon: Icons.chat_bubble_outline,
      iconColor: const Color(0xFF54776A),
      iconBackground: const Color(0xFFE1EEE8),
    ),
    AppNotification(
      id: 'notif-004',
      category: NotificationCategory.transaksi,
      action: NotificationAction.orderDetail,
      title: 'Pembayaran Berhasil Diverifikasi',
      message: 'Akad & pembayaran sebesar Rp3.200.000 untuk Slot 06 Kelompok Sapi #04 telah lunas. E-Sertifikat siap diunduh.',
      timeLabel: 'Kemarin, 14:30 WIB',
      createdAt: DateTime(2026, 12, 10, 14, 30),
      icon: Icons.check_circle_outline,
      iconColor: const Color(0xFF16834A),
      iconBackground: const Color(0xFFDDF8E5),
      orderId: 4,
      orderNumber: 'ORD-99210-QRN',
      isRead: true,
    ),
    AppNotification(
      id: 'notif-005',
      category: NotificationCategory.infoIbadah,
      action: NotificationAction.information,
      title: 'Pengingat Tabungan Kurban',
      message: 'Setoran rutin bulanan Tabungan Kurban Digital Anda dijadwalkan besok sebesar Rp500.000.',
      timeLabel: 'Kemarin, 09:00 WIB',
      createdAt: DateTime(2026, 12, 10, 9),
      icon: Icons.event_note_outlined,
      iconColor: const Color(0xFF54776A),
      iconBackground: const Color(0xFFE1EEE8),
      isRead: true,
    ),
    AppNotification(
      id: 'notif-006',
      category: NotificationCategory.infoIbadah,
      action: NotificationAction.information,
      title: 'Laporan Mingguan QRvest',
      message: 'Bobot kambing Etawa pada portofolio investasi Anda naik +1,8 kg minggu ini. Kondisi sehat.',
      timeLabel: '2 hari yang lalu',
      createdAt: DateTime(2026, 12, 9, 8),
      icon: Icons.trending_up_rounded,
      iconColor: const Color(0xFF16834A),
      iconBackground: const Color(0xFFDDF8E5),
      isRead: true,
    ),
  ];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    NotificationStore.instance.addListener(_onCalendarReminderChanged);
    _loadNotifications();

    // Memeriksa reminder yang baru jatuh tempo selama aplikasi terbuka.
    _refreshTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      _loadNotifications();
    });
  }

  Future<void> _loadNotifications() async {
    if (_isLoadingNotifications) return;
    _isLoadingNotifications = true;

    try {
      final rows = await CalendarNotificationService.getNotifications();
      final remoteItems = rows.map(_notificationFromJson).toList();
      if (!mounted) return;

      setState(() {
        _notifications
          ..clear()
          ..addAll(remoteItems);
      });
    } catch (e) {
      // Jika backend belum dapat dijangkau, data preview yang sudah ada tetap tampil.
      debugPrint('Gagal memuat notifikasi backend: $e');
    } finally {
      _isLoadingNotifications = false;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _loadNotifications();
    }
  }

  AppNotification _notificationFromJson(Map<String, dynamic> json) {
    final categoryValue = (json['category'] ?? 'infoIbadah').toString();
    final actionValue = (json['action'] ?? 'information').toString();
    final category = switch (categoryValue) {
      'transaksi' => NotificationCategory.transaksi,
      'promo' => NotificationCategory.promo,
      _ => NotificationCategory.infoIbadah,
    };
    final action = actionValue == 'orderDetail'
        ? NotificationAction.orderDetail
        : NotificationAction.information;
    final createdAt = DateTime.tryParse(
          (json['scheduledAt'] ?? json['createdAt'] ?? '').toString(),
        )?.toLocal() ?? DateTime.now();

    final IconData icon = category == NotificationCategory.transaksi
        ? Icons.receipt_long_outlined
        : category == NotificationCategory.promo
            ? Icons.sell_outlined
            : Icons.event_note_outlined;
    final Color iconColor = category == NotificationCategory.promo
        ? const Color(0xFF8A4B12)
        : _green;

    return AppNotification(
      id: (json['id'] ?? '').toString(),
      category: category,
      action: action,
      title: (json['title'] ?? 'Notifikasi').toString(),
      message: (json['message'] ?? '').toString(),
      timeLabel: _formatTimeLabel(createdAt),
      createdAt: createdAt,
      icon: icon,
      iconColor: iconColor,
      iconBackground: category == NotificationCategory.promo
          ? const Color(0xFFFFE5C7)
          : const Color(0xFFDDF4E5),
      orderId: json['orderId'] is num ? (json['orderId'] as num).toInt() : null,
      orderNumber: json['orderNumber']?.toString(),
      isRead: json['isRead'] == true,
    );
  }

  String _formatTimeLabel(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(date.year, date.month, date.day);
    final difference = today.difference(day).inDays;
    final time = '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    if (difference == 0) return 'Hari ini, $time';
    if (difference == 1) return 'Kemarin, $time';
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}, $time';
  }

  void _onCalendarReminderChanged() {
    if (mounted) _loadNotifications();
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    NotificationStore.instance.removeListener(_onCalendarReminderChanged);
    super.dispose();
  }

  List<AppNotification> get _visibleNotifications {
    final filtered = _notifications.where((item) {
      switch (_selectedFilter) {
        case NotificationFilter.semua:
          return true;
        case NotificationFilter.transaksi:
          return item.category == NotificationCategory.transaksi;
        case NotificationFilter.promo:
          return item.category == NotificationCategory.promo;
        case NotificationFilter.infoIbadah:
          return item.category == NotificationCategory.infoIbadah;
      }
    }).toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return filtered;
  }

  int get _unreadCount => _notifications.where((item) => !item.isRead).length;

  void _markAllAsRead() {
    setState(() {
      for (var i = 0; i < _notifications.length; i++) {
        _notifications[i] = _notifications[i].copyWith(isRead: true);
      }
    });
    _showMessage('Semua notifikasi ditandai sudah dibaca.');
    CalendarNotificationService.markAllAsRead().catchError((e) {
      debugPrint('Gagal memperbarui status notifikasi: $e');
    });
  }

  void _markAsRead(String id) {
    final index = _notifications.indexWhere((item) => item.id == id);
    if (index == -1 || _notifications[index].isRead) return;

    setState(() {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
    });
    if (int.tryParse(id) != null) {
      CalendarNotificationService.markAsRead(id).catchError((e) {
        debugPrint('Gagal menandai notifikasi dibaca: $e');
      });
    }
  }

  void _deleteNotification(String id) {
    final index = _notifications.indexWhere((item) => item.id == id);
    if (index == -1) return;

    final removed = _notifications[index];
    setState(() => _notifications.removeAt(index));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Notifikasi dihapus.'),
        // Data preview dapat diurungkan secara lokal. Penghapusan server
        // bersifat permanen karena endpoint backend belum menyediakan restore.
        action: int.tryParse(id) == null
            ? SnackBarAction(
                label: 'Urungkan',
                onPressed: () {
                  setState(
                    () => _notifications.insert(
                      index.clamp(0, _notifications.length).toInt(),
                      removed,
                    ),
                  );
                },
              )
            : null,
      ),
    );
    if (int.tryParse(id) != null) {
      CalendarNotificationService.deleteNotification(id).catchError((e) {
        debugPrint('Gagal menghapus notifikasi: $e');
      });
    }
  }

  Future<void> _deleteAllNotifications() async {
    if (_notifications.isEmpty) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus semua notifikasi?'),
        content: const Text('Semua notifikasi akan dihapus dari daftar ini.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: _green),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus semua'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    setState(_notifications.clear);
    _showMessage('Semua notifikasi berhasil dihapus.');
    CalendarNotificationService.deleteAllNotifications().catchError((e) {
      debugPrint('Gagal menghapus seluruh notifikasi: $e');
    });
  }

  void _openNotification(AppNotification item) {
    _markAsRead(item.id);

    if (item.action == NotificationAction.orderDetail) {
      final orderId = item.orderId;
      if (orderId == null) {
        _showMessage('ID pesanan belum tersedia untuk notifikasi ini.');
        return;
      }

      // TODO(API/NAV): Hubungkan callback ini ke halaman detail pesanan.
      // Contoh dari parent: NotifikasiPage(onOpenOrder: (id) =>
      // Navigator.push(context, MaterialPageRoute(
      //   builder: (_) => OrderDetailPage(orderId: id))));
      if (widget.onOpenOrder != null) {
        widget.onOpenOrder!(orderId);
      } else {
        _showMessage('Hubungkan onOpenOrder ke halaman detail pesanan.');
      }
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _InformasiNotifikasiPage(
          notification: _notifications.firstWhere(
            (notification) => notification.id == item.id,
            orElse: () => item.copyWith(isRead: true),
          ),
          onDelete: () {
            Navigator.pop(context);
            _deleteNotification(item.id);
          },
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _visibleNotifications;

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: _dark),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text(
          'Notifikasi',
          style: TextStyle(
            color: _dark,
            fontSize: 19,
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            tooltip: 'Aksi notifikasi',
            icon: const Icon(Icons.more_horiz, color: _dark),
            onSelected: (value) {
              if (value == 'read') _markAllAsRead();
              if (value == 'delete') _deleteAllNotifications();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'read', child: Text('Tandai semua dibaca')),
              PopupMenuItem(
                value: 'delete',
                child: Text('Hapus semua notifikasi'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          _buildFilterTabs(),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Row(
              children: [
                Text(
                  _unreadCount == 0
                      ? 'Tidak ada pesan baru'
                      : '$_unreadCount pesan belum dibaca',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                if (_unreadCount > 0)
                  TextButton(
                    onPressed: _markAllAsRead,
                    style: TextButton.styleFrom(
                      foregroundColor: _green,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'Tandai dibaca',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? _buildEmptyState()
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    children: _buildGroupedNotifications(items),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTabs() {
    const filters = [
      NotificationFilter.semua,
      NotificationFilter.transaksi,
      NotificationFilter.promo,
      NotificationFilter.infoIbadah,
    ];
    const labels = {
      NotificationFilter.semua: 'Semua',
      NotificationFilter.transaksi: 'Transaksi',
      NotificationFilter.promo: 'Promo',
      NotificationFilter.infoIbadah: 'Info Ibadah',
    };

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: SizedBox(
        height: 36,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: filters.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final filter = filters[index];
            final selected = _selectedFilter == filter;
            return InkWell(
              borderRadius: BorderRadius.circular(22),
              onTap: () => setState(() => _selectedFilter = filter),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                padding: const EdgeInsets.symmetric(horizontal: 17),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? _green : const Color(0xFFF5F6F8),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Text(
                  labels[filter]!,
                  style: TextStyle(
                    color: selected ? Colors.white : _dark,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  List<Widget> _buildGroupedNotifications(List<AppNotification> items) {
    final today = <AppNotification>[];
    final yesterday = <AppNotification>[];
    final older = <AppNotification>[];

    for (final item in items) {
      final age = DateTime.now().difference(item.createdAt).inDays;
      if (age <= 0) {
        today.add(item);
      } else if (age == 1) {
        yesterday.add(item);
      } else {
        older.add(item);
      }
    }

    final widgets = <Widget>[];
    void addGroup(String title, List<AppNotification> group) {
      if (group.isEmpty) return;
      widgets.add(
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
          child: Text(
            title,
            style: const TextStyle(
              color: _dark,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      );
      widgets.add(
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Container(
            color: Colors.white,
            child: Column(
              children: [
                for (var i = 0; i < group.length; i++) ...[
                  _buildNotificationTile(group[i]),
                  if (i != group.length - 1)
                    const Divider(height: 1, indent: 70),
                ],
              ],
            ),
          ),
        ),
      );
    }

    addGroup('Hari Ini', today);
    addGroup('Kemarin', yesterday);
    addGroup('Sebelumnya', older);
    return widgets;
  }

  Widget _buildNotificationTile(AppNotification item) {
    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 22),
        color: const Color(0xFFFFE7E7),
        child: const Icon(Icons.delete_outline, color: Colors.red),
      ),
      onDismissed: (_) => _deleteNotification(item.id),
      child: Material(
        color: item.isRead ? Colors.white : const Color(0xFFECFAF0),
        child: InkWell(
          onTap: () => _openNotification(item),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: item.iconBackground,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(item.icon, color: item.iconColor, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(
                          color: _dark,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.message,
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 11.5,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        item.timeLabel,
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!item.isRead) ...[
                  const SizedBox(width: 8),
                  Container(
                    width: 9,
                    height: 9,
                    margin: const EdgeInsets.only(top: 5),
                    decoration: const BoxDecoration(
                      color: _green,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: Color(0xFFE8F0EA),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_none_rounded,
                color: _green,
                size: 34,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Belum ada notifikasi',
              style: TextStyle(
                color: _dark,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              'Notifikasi pada kategori ini akan muncul di sini.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

/// Halaman detail hanya untuk notifikasi informatif seperti promo dan pengingat.
/// Notifikasi transaksi tidak pernah diarahkan ke halaman ini.
class _InformasiNotifikasiPage extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback onDelete;

  const _InformasiNotifikasiPage({
    required this.notification,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Color(0xFF202A25)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Informasi',
          style: TextStyle(
            color: Color(0xFF202A25),
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Hapus notifikasi',
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline, color: Color(0xFF9B3939)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFDDF4E5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _categoryLabel(notification.category),
                  style: const TextStyle(
                    color: Color(0xFF175C3B),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                notification.timeLabel,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            notification.title,
            style: const TextStyle(
              color: Color(0xFF202A25),
              fontSize: 22,
              height: 1.25,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFECEFF0)),
            ),
            child: Text(
              notification.message,
              style: TextStyle(
                color: Colors.grey.shade800,
                fontSize: 14,
                height: 1.65,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _categoryLabel(NotificationCategory category) {
    switch (category) {
      case NotificationCategory.transaksi:
        return 'Transaksi';
      case NotificationCategory.promo:
        return 'Promo';
      case NotificationCategory.infoIbadah:
        return 'Info Ibadah';
    }
  }
}
