
import 'package:flutter/material.dart';

import '../organisms/app_bottom_navigation.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  final int currentIndex;
  final ValueChanged<int> onTabChanged;

  const MainLayout({
    super.key,
    required this.child,
    required this.currentIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: currentIndex,
        onTap: onTabChanged,
      ),
    );
  }
}
