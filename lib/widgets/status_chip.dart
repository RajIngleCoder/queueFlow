import 'package:flutter/material.dart';

class StatusChip extends StatelessWidget {
  final String label;
  final String statusType;
  final IconData? icon;

  const StatusChip({
    super.key,
    required this.label,
    required this.statusType,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;

    switch (statusType) {
      case 'active':
        bg = const Color(0xff6ffb85); // secondary-container
        fg = const Color(0xff00732a); // on-secondary-container
        break;
      case 'waiting':
        bg = const Color(0xfff1c100); // tertiary-fixed-dim
        fg = const Color(0xff4f3d00);
        break;
      case 'ready':
        bg = const Color(0xffe8f5e9);
        fg = const Color(0xff006e28);
        break;
      case 'cancelled':
        bg = const Color(0xffffdad6); // error-container
        fg = const Color(0xffba1a1a); // error
        break;
      case 'primary':
        bg = const Color(0x1a0058bc); // primary light
        fg = const Color(0xff0058bc); // primary
        break;
      case 'vip':
        // simplified, css uses gradient
        bg = const Color(0xffffeaa7);
        fg = const Color(0xff4a3800);
        break;
      default:
        bg = const Color(0xffe4e2e4);
        fg = const Color(0xff414755);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(9999),
        gradient: statusType == 'vip' 
          ? const LinearGradient(colors: [Color(0xffffeaa7), Color(0xfffdcb6e)], begin: Alignment.topLeft, end: Alignment.bottomRight) 
          : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label.toUpperCase(),
            style: TextStyle(
              color: fg,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.6,
            ),
          ),
        ],
      ),
    );
  }
}
