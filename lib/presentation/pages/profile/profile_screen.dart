
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../presentation/organisms/profile_menu.dart';
import '../../../core/theme/app_theme.dart';
import '../../../providers/auth_provider.dart';
import '../../../data/services/auth_service.dart';
import '../items/my_reports_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    try {
      await context.read<AuthProvider>().signOut();
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to log out: $e')),
      );
    }
  }

  Widget _buildProfileHeader(BuildContext context) {
    final user = context.watch<AuthProvider>().user;

    if (user == null) {
      return _profileDetails('Guest User', 'Not logged in');
    }

    return FutureBuilder<Map<String, dynamic>?>(
      future: AuthService().getUserData(user.uid),
      builder: (context, userSnapshot) {
        if (userSnapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(30),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final userData = userSnapshot.data;
        final firestoreName = userData?['full_name'];

        final name = firestoreName is String &&
                firestoreName.trim().isNotEmpty
            ? firestoreName.trim()
            : (user.displayName?.trim().isNotEmpty == true
                ? user.displayName!.trim()
                : 'User');

        final email = user.email ?? 'No email available';

        return _profileDetails(name, email);
      },
    );
  }

  Widget _profileDetails(String name, String email) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Column(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.divider,
                  width: 2,
                ),
              ),
              child: const Icon(
                Icons.person,
                size: 40,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              email,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: AppColors.primary,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.settings_outlined,
              color: Colors.white,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(context),

            const SizedBox(height: 12),

            ProfileMenu(
              onMyReportsTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const MyReportsScreen(),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Material(
              color: Colors.white,
              child: ListTile(
                leading: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.danger.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.logout,
                    color: AppColors.danger,
                    size: 18,
                  ),
                ),
                title: const Text(
                  'Log Out',
                  style: TextStyle(
                    color: AppColors.danger,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onTap: () => _logout(context),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
