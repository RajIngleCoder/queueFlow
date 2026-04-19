import 'package:flutter/material.dart';
import '../../services/app_state.dart';
import '../../widgets/custom_button.dart';

class OwnerDashboardScreen extends StatelessWidget {
  const OwnerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState(),
      builder: (context, _) {
        final state = AppState();
        final theme = Theme.of(context).colorScheme;
        final queue = state.waitingQueue;
        final currentlyServing = queue.isNotEmpty ? queue.first : null;
        final servedCount = 9 - queue.length;

        return Scaffold(
          backgroundColor: theme.surfaceContainerLow,
          body: Column(children: [
            // Header
            Container(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 48, bottom: 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xff0047a8), Color(0xff0070eb)]),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(32), bottomRight: Radius.circular(32)),
              ),
              child: SafeArea(
                bottom: false,
                top: false,
                child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    const Text('Tech Hub Support', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(999)),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xff6ffb85), shape: BoxShape.circle)),
                        const SizedBox(width: 6),
                        const Text('LIVE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
                      ]),
                    ),
                  ]),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(24)),
                    child: Row(children: [
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('CURRENTLY SERVING', style: TextStyle(fontSize: 10.4, fontWeight: FontWeight.bold, letterSpacing: 1.28, color: Colors.white.withOpacity(0.6))),
                        const SizedBox(height: 4),
                        Text(
                          currentlyServing != null ? '#${currentlyServing.position}' : '--',
                          style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: Colors.white, height: 1.0),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          currentlyServing?.name ?? 'Queue is empty',
                          style: TextStyle(fontSize: 13, color: Colors.white.withOpacity(0.75), fontWeight: FontWeight.w500),
                        ),
                        Text(
                          currentlyServing?.type ?? '',
                          style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.5)),
                        ),
                      ])),
                    ]),
                  ),
                ]),
              ),
            ),

            Expanded(child: Column(children: [
              // Stats row
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(children: [
                  _buildStatCard('${queue.length}', 'Waiting', theme.onSurface, context),
                  const SizedBox(width: 10),
                  _buildStatCard('$servedCount', 'Served', theme.secondary, context),
                  const SizedBox(width: 10),
                  _buildStatCard('${queue.length * 3}m', 'Backlog', theme.tertiary, context),
                ]),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('Live Queue', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text('${queue.length} waiting', style: TextStyle(fontSize: 13, color: theme.onSurfaceVariant)),
                ]),
              ),
              const SizedBox(height: 12),

              Expanded(
                child: queue.isEmpty
                    ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Icon(Icons.check_circle, size: 64, color: theme.secondary),
                        const SizedBox(height: 8),
                        Text('Queue is Empty!', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: theme.secondary)),
                        Text('Everyone has been served 🎉', style: TextStyle(color: theme.onSurfaceVariant)),
                      ]))
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: queue.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final person = queue[index];
                          final isRaj = person.id == 'raj';
                          return Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: isRaj ? theme.primaryContainer.withOpacity(0.15) : Colors.white,
                              borderRadius: BorderRadius.circular(24),
                              border: isRaj ? Border.all(color: theme.primary.withOpacity(0.3), width: 1.5) : null,
                              boxShadow: const [BoxShadow(color: Color(0x0f1b1b1d), blurRadius: 16, offset: Offset(0, 2))],
                            ),
                            child: Row(children: [
                              Container(
                                width: 40, height: 40,
                                decoration: BoxDecoration(
                                  color: isRaj ? theme.primaryContainer : theme.surfaceContainerLow,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                alignment: Alignment.center,
                                child: Text('${person.position}', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: isRaj ? theme.primary : theme.onSurface)),
                              ),
                              const SizedBox(width: 12),
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Row(children: [
                                  Flexible(child: Text(person.name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: theme.onSurface), maxLines: 1, overflow: TextOverflow.ellipsis)),
                                  if (isRaj) ...[
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(color: theme.primaryContainer, borderRadius: BorderRadius.circular(999)),
                                      child: Text('You', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: theme.primary)),
                                    ),
                                  ],
                                ]),
                                Text(person.type, style: TextStyle(fontSize: 11.5, color: theme.onSurfaceVariant)),
                              ])),
                              Wrap(spacing: 6, children: [
                                _buildIconAction(Icons.check, theme.secondaryContainer, theme.onSecondaryContainer, () {
                                  AppState().serveNext();
                                }),
                                _buildIconAction(Icons.close, theme.errorContainer, theme.error, () {}),
                              ]),
                            ]),
                          );
                        },
                      ),
              ),
            ])),

            // Sticky Serve Next
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Color(0x0f1b1b1d), blurRadius: 16, offset: Offset(0, -2))]),
              child: CustomButton(
                text: queue.isEmpty ? 'Queue Empty' : 'Serve Next',
                icon: Icons.check_circle_outline,
                isFullWidth: true,
                onPressed: queue.isEmpty ? null : () => AppState().serveNext(),
              ),
            ),
          ]),
        );
      },
    );
  }

  Widget _buildStatCard(String numText, String label, Color numColor, BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [BoxShadow(color: Color(0x0f1b1b1d), blurRadius: 16, offset: Offset(0, 2))],
        ),
        child: Column(children: [
          Text(numText, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: numColor), maxLines: 1),
          const SizedBox(height: 2),
          FittedBox(child: Text(label.toUpperCase(), style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.bold, letterSpacing: 0.8, color: Theme.of(context).colorScheme.onSurfaceVariant))),
        ]),
      ),
    );
  }

  Widget _buildIconAction(IconData icon, Color bg, Color fg, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34, height: 34,
        decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
        alignment: Alignment.center,
        child: Icon(icon, size: 16, color: fg),
      ),
    );
  }
}
