import 'package:flutter/material.dart';
import '../core/mock_data.dart';
import '../widgets/status_chip.dart';
import '../widgets/queue_card.dart';

class MyQueuesScreen extends StatefulWidget {
  const MyQueuesScreen({super.key});

  @override
  State<MyQueuesScreen> createState() => _MyQueuesScreenState();
}

class _MyQueuesScreenState extends State<MyQueuesScreen> {
  bool isActive = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: theme.surfaceContainerLow,
      appBar: AppBar(
        title: const Text('My Queues', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        leading: const SizedBox.shrink(), // Hiding back button as it'll be in bottom nav
        leadingWidth: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () { 
              // Usually this would be handled by switching bottom nav, 
              // but we are pushing for the mockup effect. Or we can just ignore.
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: theme.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => isActive = true),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: isActive ? Colors.white : Colors.transparent,
                          borderRadius: BorderRadius.circular(999),
                          boxShadow: isActive ? const [
                            BoxShadow(
                              color: Color(0x0f1b1b1d),
                              blurRadius: 16,
                              offset: Offset(0, 2),
                            )
                          ] : null,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Active',
                          style: TextStyle(
                            fontSize: 13.1, // 0.82rem
                            fontWeight: FontWeight.w600,
                            color: isActive ? theme.primary : theme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => isActive = false),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: !isActive ? Colors.white : Colors.transparent,
                          borderRadius: BorderRadius.circular(999),
                          boxShadow: !isActive ? const [
                            BoxShadow(
                              color: Color(0x0f1b1b1d),
                              blurRadius: 16,
                              offset: Offset(0, 2),
                            )
                          ] : null,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'History',
                          style: TextStyle(
                            fontSize: 13.1,
                            fontWeight: FontWeight.w600,
                            color: !isActive ? theme.primary : theme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: isActive ? _buildActiveList() : _buildHistoryList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveList() {
    return ListView.builder(
      key: const ValueKey('active'),
      padding: EdgeInsets.zero,
      itemCount: MockData.activeQueues.length,
      itemBuilder: (context, index) {
        final q = MockData.activeQueues[index];
        return Column(
          children: [
            QueueCard(
              title: q['name'],
              location: q['location'],
              position: q['position'],
              waitTime: q['waitTime'],
              status: q['status'],
              ticketId: q['ticketId'],
              onTap: () => Navigator.pushNamed(context, '/queue-status'),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  Text(
                    'TICKET ID',
                    style: TextStyle(
                      fontSize: 10.4,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.28,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    q['ticketId'],
                    style: const TextStyle(
                      fontSize: 12.8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: (){},
                    style: TextButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.08),
                      foregroundColor: Theme.of(context).colorScheme.primary,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    ),
                    child: const Text('View QR', style: TextStyle(fontSize: 12)),
                  )
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }

  Widget _buildHistoryList() {
    return ListView.separated(
      key: const ValueKey('history'),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      itemCount: MockData.queueHistory.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final h = MockData.queueHistory[index];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0f1b1b1d),
                blurRadius: 16,
                offset: Offset(0, 2),
              )
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(h['icon'], style: const TextStyle(fontSize: 20)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      h['name'],
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${h['date']} · ${h['description']}',
                      style: TextStyle(fontSize: 11.5, color: Theme.of(context).colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              StatusChip(label: h['status'], statusType: h['statusType']),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right, color: Theme.of(context).colorScheme.onSurfaceVariant),
            ],
          ),
        );
      },
    );
  }
}
