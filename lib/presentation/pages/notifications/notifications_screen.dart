
import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../presentation/organisms/notification_list.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: AppColors.primary,
        automaticallyImplyLeading: false,
      ),
      body: const NotificationList(),
    );
  }
}
