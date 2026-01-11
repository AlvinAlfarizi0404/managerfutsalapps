import 'notification_model.dart';

class NotificationService {
  static final NotificationService _instance =
      NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final List<AppNotification> notifications = [];

  void addNotification(AppNotification notif) {
    notifications.insert(0, notif);
  }

  int get count => notifications.length;
}
