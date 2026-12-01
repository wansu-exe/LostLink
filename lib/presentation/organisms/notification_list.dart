
import 'package:flutter/material.dart';

import '../../data/services/mock_data.dart';
import '../molecules/notification_tile.dart';

class NotificationList extends StatelessWidget {
  const NotificationList({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = MockData.notifications;

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: notifications.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final notification = notifications[index];

        return NotificationTile(
          message: notification.message,
          isRead: notification.isRead,
          time: notification.time,
          type: notification.type,
        );
      },
    );
  }
}
