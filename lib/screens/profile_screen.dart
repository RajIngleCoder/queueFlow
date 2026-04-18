import 'package:flutter/material.dart';
import '../widgets/status_chip.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: theme.surfaceContainerLow,
      body: Column(
        children: [
          // Profile Header
          Container(
            padding: const EdgeInsets.all(32),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xff0047a8), Color(0xff0070eb)],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white.withOpacity(0.4), width: 3),
                    ),
                    alignment: Alignment.center,
                    child: const Text('R', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                  const SizedBox(height: 12),
                  const Text('Raj Sharma', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 4),
                  Text('+91 98765 43210', style: TextStyle(fontSize: 12.5, color: Colors.white.withOpacity(0.65))),
                  const SizedBox(height: 16),
                  
                  // Stats row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildHeaderStat('24', 'QUEUES'),
                      Container(width: 1, height: 24, color: Colors.white.withOpacity(0.15), margin: const EdgeInsets.symmetric(horizontal: 16)),
                      _buildHeaderStat('4.8h', 'TIME SAVED'),
                      Container(width: 1, height: 24, color: Colors.white.withOpacity(0.15), margin: const EdgeInsets.symmetric(horizontal: 16)),
                      _buildHeaderStat('Pro', 'PLAN'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildProfileItem(
                    title: 'Personal Info',
                    desc: 'Name, phone, email',
                    icon: Icons.person,
                    iconBg: theme.primary.withOpacity(0.1),
                    iconColor: theme.primary,
                    trailingIcon: Icons.chevron_right,
                    onTap: (){},
                  ),
                  const SizedBox(height: 12),
                  _buildProfileItem(
                    title: 'Notifications',
                    desc: 'Alerts & preferences',
                    icon: Icons.notifications,
                    iconBg: theme.secondary.withOpacity(0.1),
                    iconColor: theme.secondary,
                    trailingIcon: Icons.chevron_right,
                    onTap: (){},
                  ),
                  const SizedBox(height: 12),
                  _buildProfileItem(
                    title: 'QueueFlow Pro',
                    desc: 'Priority skips & perks',
                    icon: Icons.star,
                    iconBg: theme.tertiary.withOpacity(0.1),
                    iconColor: theme.tertiary,
                    trailingWidget: const StatusChip(label: 'Pro', statusType: 'vip'),
                    onTap: (){},
                  ),
                  const SizedBox(height: 12),
                  _buildProfileItem(
                    title: 'Help & Support',
                    desc: 'FAQs, contact us',
                    icon: Icons.help,
                    iconBg: theme.surfaceContainer,
                    iconColor: theme.outline,
                    trailingIcon: Icons.chevron_right,
                    onTap: (){},
                  ),
                  const SizedBox(height: 12),
                  _buildProfileItem(
                    title: 'Log Out',
                    desc: 'Sign out of your account',
                    icon: Icons.logout,
                    iconBg: theme.errorContainer,
                    iconColor: theme.error,
                    titleColor: theme.error,
                    onTap: () {
                      Navigator.pushReplacementNamed(context, '/'); // go back to onboarding
                    },
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildHeaderStat(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
        Text(
          label,
          style: TextStyle(
            fontSize: 10.4,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.96,
            color: Colors.white.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileItem({
    required String title,
    required String desc,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    Color? titleColor,
    IconData? trailingIcon,
    Widget? trailingWidget,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(color: Color(0x0f1b1b1d), blurRadius: 16, offset: Offset(0, 2))
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: titleColor ?? const Color(0xff1b1b1d))),
                  const SizedBox(height: 2),
                  Text(desc, style: const TextStyle(fontSize: 11.5, color: Color(0xff414755))),
                ],
              ),
            ),
            if (trailingIcon != null)
              Icon(trailingIcon, color: const Color(0xff414755))
            else if (trailingWidget != null)
              trailingWidget,
          ],
        ),
      ),
    );
  }
}
