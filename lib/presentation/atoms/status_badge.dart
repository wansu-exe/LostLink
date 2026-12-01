import 'package:flutter/material.dart';

import '../../models/item_model.dart';
import '../../core/theme/app_theme.dart';

class StatusBadge extends StatelessWidget {
  final ItemStatus status;

  const StatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final isLost = status == ItemStatus.lost;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: isLost ? AppColors.lostBadge : AppColors.foundBadge,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        isLost ? 'Lost' : 'Found',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}