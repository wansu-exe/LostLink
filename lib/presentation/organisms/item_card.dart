
import 'package:flutter/material.dart';

import '../../models/item_model.dart';
import '../../core/theme/app_theme.dart';
import '../atoms/status_badge.dart';
import '../molecules/item_info_row.dart';

class ItemCard extends StatelessWidget {
  final ItemModel item;
  final VoidCallback? onTap;

  const ItemCard({
    super.key,
    required this.item,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: Container(
                width: 90,
                height: 90,
                color: AppColors.background,
                child: Stack(
                  children: [
                    Center(
                      child: Icon(
                        _categoryIcon(item.category),
                        color: AppColors.primary.withOpacity(0.3),
                        size: 36,
                      ),
                    ),
                    Positioned(
                      top: 6,
                      left: 6,
                      child: StatusBadge(status: item.status),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    ItemInfoRow(
                      text: item.location,
                      icon: Icons.location_on_outlined,
                    ),
                    const SizedBox(height: 4),
                    ItemInfoRow(
                      text: _formatDate(item.date),
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(
                Icons.bookmark_border,
                color: AppColors.textSecondary,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _categoryIcon(String cat) {
    switch (cat) {
      case 'Electronics':
        return Icons.headphones;
      case 'Bags':
        return Icons.backpack_outlined;
      case 'ID / Cards':
        return Icons.badge_outlined;
      case 'Keys':
        return Icons.key_outlined;
      default:
        return Icons.inventory_2_outlined;
    }
  }

  String _formatDate(DateTime d) {
    final diff = DateTime.now().difference(d);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}
