import 'package:flutter/material.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            icon: Icons.home_filled, // Filled home icon 
            label: 'Home',
            isActive: currentIndex == 0,
            onTap: () => onTap(0),
          ),
          _NavItem(
            icon: Icons.confirmation_number,
            label: 'My Queues',
            isActive: currentIndex == 1,
            hasBadge: true,
            onTap: () => onTap(1),
          ),
          _NavItem(
            icon: Icons.qr_code_scanner,
            label: 'Scan',
            isActive: currentIndex == 2,
            isPrimaryBtn: true,
            onTap: () => onTap(2),
          ),
          _NavItem(
            icon: Icons.notifications,
            label: 'Alerts',
            isActive: currentIndex == 3,
            hasBadge: true,
            onTap: () => onTap(3),
          ),
          _NavItem(
            icon: Icons.person,
            label: 'Profile',
            isActive: currentIndex == 4,
            onTap: () => onTap(4),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final bool isPrimaryBtn;
  final bool hasBadge;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.isPrimaryBtn = false,
    this.hasBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    Widget iconWidget = Icon(
      icon,
      size: isPrimaryBtn ? 22 : 24,
      color: isPrimaryBtn 
          ? Colors.white 
          : (isActive ? theme.primary : theme.onSurfaceVariant),
    );

    if (hasBadge) {
      iconWidget = Stack(
        clipBehavior: Clip.none,
        children: [
          iconWidget,
          Positioned(
            top: -2,
            right: -2,
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: theme.error,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.5),
              ),
            ),
          ),
        ],
      );
    }

    if (isPrimaryBtn) {
      iconWidget = Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: theme.primary,
          shape: BoxShape.circle,
        ),
        child: iconWidget,
      );
    } else if (isActive) {
      iconWidget = Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
        decoration: BoxDecoration(
          color: theme.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(9999),
        ),
        child: iconWidget,
      );
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          iconWidget,
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10, // ~ 0.65rem
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
              color: isActive ? theme.primary : theme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
