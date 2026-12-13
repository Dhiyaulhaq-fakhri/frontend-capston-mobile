import 'package:flutter/material.dart';
import 'package:frontend_capston/services/calendar_notification_service.dart';

enum NotificationCategory { transaksi, promo, infoIbadah }
enum NotificationAction { orderDetail, information }
enum NotificationFilter { semua, transaksi, promo, infoIbadah }

class AppNotification {
  final String id;
  final NotificationCategory category;
  final NotificationAction action;
  final String title;
  final String message;
  final String timeLabel;
  final DateTime createdAt;
  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final int? orderId;
  final String? orderNumber;
  final bool isRead;

  const AppNotification({
    required this.id,
    required this.category,
    required this.action,
    required this.title,
    required this.message,
    required this.timeLabel,
    required this.createdAt,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    this.orderId,
    this.orderNumber,
    this.isRead = false,
  });

  AppNotification copyWith({bool? isRead}) => AppNotification(
    id: id,
    category: category,
    action: action,
    title: title,
    message: message,
    timeLabel: timeLabel,
    createdAt: createdAt,
    icon: icon,
    iconColor: iconColor,
    iconBackground: iconBackground,
    orderId: orderId,
    orderNumber: orderNumber,
    isRead: isRead ?? this.isRead,
  );
}

/// Menyimpan operasi lintas halaman untuk reminder kalender.
/// Reminder masa depan disimpan di backend dan tidak langsung tampil sebagai notifikasi.
class NotificationStore extends ChangeNotifier {
  NotificationStore._();
  static final NotificationStore instance = NotificationStore._();

  Future<void> addCalendarReminder({
    required String title,
    required String message,
    required DateTime reminderDate,
  }) async {
    final scheduledAt = DateTime(
      reminderDate.year,
      reminderDate.month,
      reminderDate.day,
      8,
    );

    await CalendarNotificationService.createReminder(
      title: title,
      message: message,
      scheduledAt: scheduledAt,
      referenceDate:
          '${reminderDate.year.toString().padLeft(4, '0')}-'
          '${reminderDate.month.toString().padLeft(2, '0')}-'
          '${reminderDate.day.toString().padLeft(2, '0')}',
    );

    // Meminta halaman notifikasi yang sedang aktif untuk memuat ulang data server.
    notifyListeners();
  }
}
