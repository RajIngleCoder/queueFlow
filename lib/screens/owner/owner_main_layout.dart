import 'package:flutter/material.dart';
import '../../widgets/owner_bottom_nav.dart';
import 'owner_dashboard_screen.dart';
import 'owner_history_screen.dart';
import 'owner_settings_screen.dart';

class OwnerMainLayout extends StatefulWidget {
  const OwnerMainLayout({super.key});

  @override
  State<OwnerMainLayout> createState() => _OwnerMainLayoutState();
}

class _OwnerMainLayoutState extends State<OwnerMainLayout> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const OwnerDashboardScreen(),
    const OwnerHistoryScreen(),
    const OwnerSettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: OwnerBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
