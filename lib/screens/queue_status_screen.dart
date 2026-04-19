import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../widgets/custom_button.dart';

class QueueStatusScreen extends StatelessWidget {
  final String ticketId;
  const QueueStatusScreen({super.key, required this.ticketId});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState(),
      builder: (context, _) {
        final state = AppState();
        final theme = Theme.of(context).colorScheme;
        final position = state.rajPosition;
        final usersAhead = state.usersAheadOfRaj;
        final estWait = state.estimatedWaitMins;
        final stallName = 'Tech Hub Support';

        return Scaffold(
          backgroundColor: theme.surfaceContainerLow,
          appBar: AppBar(
            title: const Text('QueueFlow', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
            actions: [
              Row(children: [
                _buildLiveDot(),
                const SizedBox(width: 4),
                Text('LIVE', style: TextStyle(fontSize: 10.4, fontWeight: FontWeight.bold, color: theme.secondary, letterSpacing: 1.28)),
                const SizedBox(width: 20),
              ]),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(children: [
              // Status header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(24), bottomRight: Radius.circular(24)),
                  boxShadow: [BoxShadow(color: Color(0x0f1b1b1d), blurRadius: 16, offset: Offset(0, 2))],
                ),
                child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    _buildLiveDot(),
                    const SizedBox(width: 6),
                    Text('LIVE CONNECTION', style: TextStyle(fontSize: 11.2, fontWeight: FontWeight.bold, color: theme.secondary, letterSpacing: 1.28)),
                  ]),
                  const SizedBox(height: 10),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.storefront, size: 16, color: theme.onSurfaceVariant),
                    const SizedBox(width: 4),
                    Text(stallName, style: TextStyle(fontSize: 12.8, color: theme.onSurfaceVariant)),
                  ]),
                  const SizedBox(height: 16),
                  // Position ring
                  Container(
                    width: 140, height: 140,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [theme.primaryContainer, theme.primary]),
                      boxShadow: const [
                        BoxShadow(color: Color(0x1a0058bc), spreadRadius: 8),
                        BoxShadow(color: Color(0x400058bc), blurRadius: 40, offset: Offset(0, 16)),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text('YOUR POSITION', style: TextStyle(fontSize: 9.6, fontWeight: FontWeight.bold, color: Colors.white.withOpacity(0.7), letterSpacing: 1.6)),
                      Text('#$position', style: const TextStyle(fontSize: 56, fontWeight: FontWeight.w900, color: Colors.white, height: 1.0)),
                    ]),
                  ),
                  const SizedBox(height: 16),
                  RichText(text: TextSpan(
                    style: TextStyle(fontSize: 15.2, color: theme.onSurfaceVariant, fontFamily: 'Inter'),
                    children: [
                      const TextSpan(text: 'Approx '),
                      TextSpan(text: '$estWait mins', style: const TextStyle(fontWeight: FontWeight.bold)),
                      const TextSpan(text: ' wait'),
                    ],
                  )),
                  const SizedBox(height: 6),
                  Text('$usersAhead people ahead of you', style: TextStyle(fontSize: 11.5, color: theme.onSurfaceVariant)),
                ]),
              ),

              // Stats row
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(children: [
                  _buildStatCard('$usersAhead', 'Ahead', theme.onSurface, theme),
                  const SizedBox(width: 10),
                  _buildStatCard(usersAhead > 0 ? '#${position - usersAhead}' : '#1', 'Serving Now', theme.secondary, theme),
                  const SizedBox(width: 10),
                  _buildStatCard('${estWait}m', 'Est. Wait', theme.tertiary, theme),
                ]),
              ),

              // Progress bar
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [BoxShadow(color: Color(0x0f1b1b1d), blurRadius: 16, offset: Offset(0, 2))],
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('PROGRESS TO FRONT', style: TextStyle(fontSize: 10.4, fontWeight: FontWeight.bold, letterSpacing: 1.28, color: theme.onSurfaceVariant)),
                    Text(usersAhead == 0 ? "You're Next!" : 'On Track', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: usersAhead == 0 ? theme.error : theme.secondary)),
                  ]),
                  const SizedBox(height: 12),
                  Container(
                    height: 6,
                    decoration: BoxDecoration(color: theme.surfaceContainerHigh, borderRadius: BorderRadius.circular(999)),
                    alignment: Alignment.centerLeft,
                    child: LayoutBuilder(builder: (context, constraints) {
                      final progress = usersAhead == 0 ? 1.0 : 1.0 - (usersAhead / 9.0);
                      return Container(
                        width: constraints.maxWidth * progress.clamp(0.05, 1.0),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [theme.primaryContainer, theme.primary]),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 8),
                  Text('Tech Hub Support — Grand Central Hall', style: TextStyle(fontSize: 11.5, color: theme.onSurfaceVariant)),
                ]),
              ),

              // Actions
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.notifications_active),
                      label: const Text("Alert me when I'm 3rd in line"),
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Alert set! You\'ll be notified when you\'re 3rd 🔔')),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primary.withOpacity(0.08),
                        foregroundColor: theme.primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                        elevation: 0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  CustomButton(text: 'Leave Queue', icon: Icons.logout, type: ButtonType.danger, isFullWidth: true, onPressed: () => Navigator.pop(context)),
                ]),
              ),
            ]),
          ),
        );
      },
    );
  }

  Widget _buildStatCard(String numText, String label, Color numColor, ColorScheme theme) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [BoxShadow(color: Color(0x0f1b1b1d), blurRadius: 16, offset: Offset(0, 2))],
        ),
        child: Column(children: [
          Text(numText, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: numColor), maxLines: 1),
          const SizedBox(height: 2),
          FittedBox(child: Text(label.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.8, color: Color(0xff414755)))),
        ]),
      ),
    );
  }

  Widget _buildLiveDot() => Container(width: 10, height: 10, decoration: const BoxDecoration(color: Color(0xff006e28), shape: BoxShape.circle));
}
