import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../widgets/stall_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState(),
      builder: (context, _) {
        final state = AppState();
        final theme = Theme.of(context).colorScheme;

        return Scaffold(
          backgroundColor: theme.surface,
          body: Column(children: [
            // Header
            Container(
              padding: const EdgeInsets.only(left: 24, right: 24, bottom: 32, top: 20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xff0058bc), Color(0xff0070eb)]),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(32), bottomRight: Radius.circular(32)),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Welcome back', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.white.withOpacity(0.65))),
                      const Text('Hi Raj 👋', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                    ]),
                    Stack(alignment: Alignment.topRight, children: [
                      Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), shape: BoxShape.circle),
                        child: const Icon(Icons.notifications, color: Colors.white),
                      ),
                      Container(
                        width: 10, height: 10,
                        margin: const EdgeInsets.all(2),
                        decoration: BoxDecoration(color: theme.error, shape: BoxShape.circle, border: Border.all(color: const Color(0xff0058bc), width: 1.5)),
                      ),
                    ]),
                  ]),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(999)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Icon(Icons.location_on, size: 16, color: Colors.white.withOpacity(0.7)),
                      const SizedBox(width: 6),
                      Text('Grand Central Exhibition Hall', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w500, color: Colors.white.withOpacity(0.85))),
                      const SizedBox(width: 6),
                      Icon(Icons.expand_more, size: 16, color: Colors.white.withOpacity(0.7)),
                    ]),
                  ),
                ]),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  // Scan CTA
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [theme.primaryContainer, theme.primary]),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: const [BoxShadow(color: Color(0x4d0058bc), blurRadius: 24, offset: Offset(0, 8))],
                    ),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Scan QR to Join', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                        SizedBox(height: 2),
                        Text('Enter any queue instantly', style: TextStyle(fontSize: 12.5, color: Colors.white70)),
                      ]),
                      Container(
                        width: 52, height: 52,
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(16)),
                        child: const Icon(Icons.qr_code_scanner, color: Colors.white, size: 28),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 24),

                  // Active queue card (always visible for Raj in demo)
                  _buildSectionHeader('My Queue', 'View', () => Navigator.pushNamed(context, '/queue-status', arguments: 'raj-demo')),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/queue-status', arguments: 'raj-demo'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: const [BoxShadow(color: Color(0x0f1b1b1d), blurRadius: 16, offset: Offset(0, 2))],
                      ),
                      child: Row(children: [
                        Container(
                          width: 48, height: 48,
                          decoration: BoxDecoration(gradient: LinearGradient(colors: [theme.primaryContainer, theme.primary]), borderRadius: BorderRadius.circular(12)),
                          alignment: Alignment.center,
                          child: Text('${state.rajPosition < 10 ? "0" : ""}${state.rajPosition}', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                        ),
                        const SizedBox(width: 14),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Tech Hub Support', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: theme.onSurface)),
                          Text('Position ${state.rajPosition} · ~${state.estimatedWaitMins}m wait', style: TextStyle(fontSize: 12, color: theme.onSurfaceVariant)),
                        ])),
                        Container(width: 10, height: 10, decoration: const BoxDecoration(color: Color(0xff006e28), shape: BoxShape.circle)),
                        const SizedBox(width: 8),
                        Icon(Icons.chevron_right, color: theme.onSurfaceVariant),
                      ]),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Stalls
                  _buildSectionHeader('Nearby Stalls', 'See all', () {}),
                  const SizedBox(height: 12),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemCount: state.stalls.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final stall = state.stalls[index];
                      return StallCard(
                        title: stall['name'],
                        waitTime: stall['waitTime'],
                        lineCount: stall['lineCount'],
                        icon: stall['icon'],
                        bgColor: Color(stall['bgColor']),
                        status: stall['status'],
                        category: stall['category'],
                        statusType: stall['statusType'],
                        onTap: () => Navigator.pushNamed(context, '/queue-status', arguments: 'raj-demo'),
                        onJoin: () {
                          state.joinQueue(stall['id']);
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Joined ${stall['name']}!')));
                          Navigator.pushNamed(context, '/queue-status', arguments: 'raj-demo');
                        },
                      );
                    },
                  ),
                ]),
              ),
            ),
          ]),
        );
      },
    );
  }

  Widget _buildSectionHeader(String title, String action, VoidCallback onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        GestureDetector(onTap: onTap, child: Text(action, style: const TextStyle(fontSize: 12.8, fontWeight: FontWeight.bold, color: Color(0xff0058bc)))),
      ],
    );
  }
}
