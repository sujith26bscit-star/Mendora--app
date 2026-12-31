import 'package:firebase_messaging/firebase_messaging.dart';

class AppNotificationItem {
  final String id;
  final String title;
  final String body;
  final DateTime timestamp;
  final bool isRead;

  const AppNotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    this.isRead = false,
  });

  AppNotificationItem copyWith({bool? isRead}) {
    return AppNotificationItem(
      id: id,
      title: title,
      body: body,
      timestamp: timestamp,
      isRead: isRead ?? this.isRead,
    );
  }
}

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  Future<String?> initialize() async {
    try {
      final messaging = FirebaseMessaging.instance;
      await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      return await messaging.getToken();
    } catch (_) {
      return null;
    }
  }

  Stream<AppNotificationItem> get onForegroundMessage {
    try {
      return FirebaseMessaging.onMessage.map((message) {
        return AppNotificationItem(
          id: message.messageId ??
              'notif-${DateTime.now().microsecondsSinceEpoch}',
          title: message.notification?.title ?? 'Mendora Update',
          body: message.notification?.body ?? '',
          timestamp: DateTime.now(),
        );
      });
    } catch (_) {
      return const Stream<AppNotificationItem>.empty();
    }
  }
}
