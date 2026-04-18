import 'package:flutter/material.dart';
import '../../widgets/custom_button.dart';

class QueueStatusScreen extends StatelessWidget {
  const QueueStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: theme.surfaceContainerLow,
      appBar: AppBar(
        title: const Text(
          'QueueFlow',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Row(
            children: [
              _buildLiveDot(),
              const SizedBox(width: 4),
              Text(
                'LIVE',
                style: TextStyle(
                  fontSize: 10.4,
                  fontWeight: FontWeight.bold,
                  color: theme.secondary,
                  letterSpacing: 1.28,
                ),
              ),
              const SizedBox(width: 20),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Status Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x0f1b1b1d),
                    blurRadius: 16,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildLiveDot(),
                      const SizedBox(width: 6),
                      Text(
                        'LIVE CONNECTION',
                        style: TextStyle(
                          fontSize: 11.2,
                          fontWeight: FontWeight.bold,
                          color: theme.secondary,
                          letterSpacing: 1.28,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.storefront,
                        size: 16,
                        color: theme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Blue Bottle Coffee — Terminal 4',
                        style: TextStyle(
                          fontSize: 12.8,
                          color: theme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Position Ring
                  Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [theme.primaryContainer, theme.primary],
                      ),
                      boxShadow: const [
                        BoxShadow(color: Color(0x1a0058bc), spreadRadius: 8),
                        BoxShadow(
                          color: Color(0x400058bc),
                          blurRadius: 40,
                          offset: Offset(0, 16),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'YOUR POSITION',
                          style: TextStyle(
                            fontSize: 9.6,
                            fontWeight: FontWeight.bold,
                            color: Colors.white.withOpacity(0.7),
                            letterSpacing: 1.6,
                          ),
                        ),
                        const Text(
                          '#12',
                          style: TextStyle(
                            fontSize: 56, // 3.5rem
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 15.2,
                        color: theme.onSurfaceVariant,
                        fontFamily: 'Inter',
                      ),
                      children: const [
                        TextSpan(text: 'Approx '),
                        TextSpan(
                          text: '18 mins',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: ' wait'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '7 people moved in the last 5 mins',
                    style: TextStyle(
                      fontSize: 11.5,
                      color: theme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),

            // Stats Row
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  _buildStatCard('11', 'Ahead', theme.onSurface),
                  const SizedBox(width: 10),
                  _buildStatCard('#3', 'Now Serving', theme.secondary),
                  const SizedBox(width: 10),
                  _buildStatCard('18m', 'Est. Wait', theme.tertiary),
                ],
              ),
            ),

            // Progress
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0f1b1b1d),
                    blurRadius: 16,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'PROGRESS TO FRONT',
                        style: TextStyle(
                          fontSize: 10.4,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.28,
                          color: theme.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        'On Track',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: theme.secondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 6,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: theme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: 0.25,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [theme.primaryContainer, theme.primary],
                          ),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Front of Line Entry — Currently at Terminal 4, Gate B12',
                    style: TextStyle(
                      fontSize: 11.5,
                      color: theme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),

            // Actions
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.notifications_active),
                      label: const Text('Alert me when I\'m 3rd in line'),
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primary.withOpacity(0.08),
                        foregroundColor: theme.primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  CustomButton(
                    text: 'Leave Queue',
                    icon: Icons.logout,
                    type: ButtonType.danger,
                    isFullWidth: true,
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String numText, String label, Color numColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0f1b1b1d),
              blurRadius: 16,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              numText,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: numColor,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label.toUpperCase(),
              style: const TextStyle(
                fontSize: 10.4,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.96,
                color: Color(0xff414755), // on-surface-variant
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLiveDot() {
    return Container(
      width: 10,
      height: 10,
      decoration: const BoxDecoration(
        color: Color(0xff006e28),
        shape: BoxShape.circle,
      ),
    );
  }
}
