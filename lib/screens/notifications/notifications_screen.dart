import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../services/notification_service.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late List<AppNotificationItem> _notifications;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _notifications = [
      AppNotificationItem(
        id: 'n-1',
        title: 'New Plumbing Guide Nearby',
        body: 'Fix a Leaky Kitchen Faucet is now trending in your area.',
        timestamp: now.subtract(const Duration(minutes: 12)),
      ),
      AppNotificationItem(
        id: 'n-2',
        title: 'Comment Reply',
        body: 'Karthik replied to your tip on Laptop Cooling Fan replacement.',
        timestamp: now.subtract(const Duration(hours: 2)),
      ),
      AppNotificationItem(
        id: 'n-3',
        title: 'Learning Milestone',
        body: 'Keep going! Complete 1 more tutorial to reach your weekly goal.',
        timestamp: now.subtract(const Duration(days: 1)),
        isRead: true,
      ),
    ];

    NotificationService.instance.onForegroundMessage.listen((item) {
      if (!mounted) return;
      setState(() {
        _notifications = [item, ..._notifications];
      });
    });
  }

  void _markAllRead() {
    setState(() {
      _notifications =
          _notifications.map((n) => n.copyWith(isRead: true)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _notifications.where((n) => !n.isRead).length;

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: _notifications.isEmpty
          ? const Center(
              child: Text(
                'You are all caught up!',
                style: TextStyle(color: AppTheme.textSecondary),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                final item = _notifications[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  color: item.isRead
                      ? AppTheme.surfaceWhite
                      : AppTheme.softBlue.withOpacity(0.55),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: item.isRead
                            ? AppTheme.backgroundLight
                            : AppTheme.primaryBlue,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.notifications_rounded,
                        size: 20,
                        color: item.isRead
                            ? AppTheme.textSecondary
                            : Colors.white,
                      ),
                    ),
                    title: Text(
                      item.title,
                      style: TextStyle(
                        fontWeight:
                            item.isRead ? FontWeight.w600 : FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        item.body,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                    onTap: () {
                      setState(() {
                        _notifications[index] = item.copyWith(isRead: true);
                      });
                    },
                  ),
                );
              },
            ),
    );
  }
}
