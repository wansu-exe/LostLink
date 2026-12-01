
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class ItemInfoRow extends StatelessWidget {
  final String text;
  final IconData? icon;
  final double fontSize;

  const ItemInfoRow({
    super.key,
    required this.text,
    this.icon,
    this.fontSize = 11,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (icon != null) ...[
          Icon(
            icon,
            size: 12,
            color: AppColors.textSecondary,
          ),
          const SizedBox(width: 2),
        ],
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              color: AppColors.textSecondary,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
