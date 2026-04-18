import 'package:flutter/material.dart';
import '../../widgets/custom_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xff0058bc), Color(0xff0070eb), Color(0xff0047a8)],
            stops: [0.0, 0.6, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 48),
                      // Badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.done_all,
                              size: 16,
                              color: Colors.white.withOpacity(0.8),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              "You're Next — Proceed to Counter",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13.6,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),

                      const Text(
                        '04',
                        style: TextStyle(
                          fontSize: 112, // 7rem
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          height: 1,
                          letterSpacing: -4,
                          shadows: [
                            Shadow(
                              color: Color(0x33000000),
                              offset: Offset(0, 8),
                              blurRadius: 32,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      const Text(
                        'Skip the Line.\nJoin Digitally.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 32, // 2rem
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 12),

                      Text(
                        'Scan, join queue, and track your wait in real-time.\nExperience the freedom of time.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15.2, // ~0.95rem
                          color: Colors.white.withOpacity(0.7),
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 32),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          children: [
                            _buildFeature(
                              icon: Icons.qr_code_scanner,
                              title: 'Instant Entry',
                              desc:
                                  'No apps needed. Simply scan any vendor QR code to secure your place in line.',
                            ),
                            const SizedBox(height: 16),
                            _buildFeature(
                              icon: Icons.notifications_active,
                              title: 'Live Progress',
                              desc:
                                  'Get pinged when your turn is approaching. Grab a coffee, window shop, or just relax.',
                            ),
                            const SizedBox(height: 16),
                            _buildFeature(
                              icon: Icons.analytics,
                              title: 'Smart Estimates',
                              desc:
                                  'AI-powered wait times based on live stall performance and traffic. 99.9% accuracy rate.',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    CustomButton(
                      text: 'Get Started',
                      icon: Icons.arrow_forward,
                      type: ButtonType.surface,
                      isFullWidth: true,
                      padding: const EdgeInsets.all(16),
                      onPressed: () {
                        Navigator.pushNamed(context, '/login');
                      },
                    ),
                    const SizedBox(height: 12),
                    CustomButton(
                      text: "I'm a Stall Owner",
                      icon: Icons.storefront,
                      type: ButtonType.ghost,
                      isFullWidth: true,
                      onPressed: () {
                        // owner route not fully implemented in html, default to simple navigation
                        // for mockup we push to login as well
                        Navigator.pushNamed(context, '/login');
                      },
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Joined by 2k+ users today',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: Colors.white.withOpacity(0.5),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.trending_up,
                          size: 14,
                          color: Colors.white.withOpacity(0.5),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeature({
    required IconData icon,
    required String title,
    required String desc,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.4,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  desc,
                  style: TextStyle(
                    fontSize: 12.5,
                    color: Colors.white.withOpacity(0.65),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
