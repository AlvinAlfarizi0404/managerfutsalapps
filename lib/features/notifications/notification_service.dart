import 'package:hive_flutter/hive_flutter.dart';
import 'notification_model.dart';

class NotificationService {
  // ===== SINGLETON =====
  static final NotificationService _instance =
      NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  // ===== HIVE BOX =====
  Box<AppNotification> get _box =>
      Hive.box<AppNotification>('notifications');

  // ===== AMBIL SEMUA NOTIF (TERBARU DI ATAS) =====
  List<AppNotification> get notifications =>
      _box.values.toList().reversed.toList();

  // ===== TAMBAH NOTIF =====
  void addNotification(AppNotification notif) {
    _box.add(notif);
  }

  // ===== JUMLAH NOTIF =====
  int get count => _box.length;

  // ===== HAPUS SEMUA NOTIF =====
  void clearAll() {
    _box.clear();
  }

  // ===== HAPUS SATU NOTIF (OPSIONAL, NILAI PLUS) =====
  void deleteAt(int index) {
    _box.deleteAt(index);
  }
}
