
import 'package:flutter/material.dart';

import '../molecules/profile_menu_item.dart';
import '../../core/theme/app_theme.dart';

class ProfileMenu extends StatelessWidget {
  final VoidCallback onMyReportsTap;

  const ProfileMenu({
    super.key,
    required this.onMyReportsTap,
  });

  Widget _divider() {
    return const Divider(
      height: 1,
      indent: 60,
      color: AppColors.divider,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          ProfileMenuItem(
            icon: Icons.list_alt_outlined,
            label: 'My Reports',
            onTap: onMyReportsTap,
          ),
          _divider(),
          const ProfileMenuItem(
            icon: Icons.bookmark_outline,
            label: 'Saved Items',
          ),
          _divider(),
          const ProfileMenuItem(
            icon: Icons.settings_outlined,
            label: 'Settings',
          ),
          _divider(),
          const ProfileMenuItem(
            icon: Icons.help_outline,
            label: 'Help & Support',
          ),
          _divider(),
          const ProfileMenuItem(
            icon: Icons.info_outline,
            label: 'About LostLink',
          ),
        ],
      ),
    );
  }
}
