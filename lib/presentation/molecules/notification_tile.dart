
import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../models/item_model.dart';

class NotificationTile extends StatelessWidget {
  final String message;
  final bool isRead;
  final DateTime time;
  final NotificationType type;

  const NotificationTile({
    super.key,
    required this.message,
    required this.isRead,
    required this.time,
    required this.type,
  });

  IconData _icon() {
    switch (type) {
      case NotificationType.update:
        return Icons.campaign_outlined;
      case NotificationType.match:
        return Icons.check_circle_outline;
      case NotificationType.claimed:
        return Icons.inventory_2_outlined;
      case NotificationType.reminder:
        return Icons.notifications_outlined;
    }
  }

  Color _iconBg() {
    switch (type) {
      case NotificationType.update:
        return AppColors.primary;
      case NotificationType.match:
        return AppColors.foundBadge;
      case NotificationType.claimed:
        return Colors.orange;
      case NotificationType.reminder:
        return Colors.amber.shade700;
    }
  }

  String _timeAgo() {
    final diff = DateTime.now().difference(time);

    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    }

    if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    }

    return '${diff.inDays}d ago';
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isRead
          ? Colors.white
          : AppColors.primary.withValues(alpha: 0.05),
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 6,
        ),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: _iconBg(),
            shape: BoxShape.circle,
          ),
          child: Icon(
            _icon(),
            color: Colors.white,
            size: 20,
          ),
        ),
        title: Text(
          message,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isRead ? FontWeight.w400 : FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        trailing: Text(
          _timeAgo(),
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
