import 'package:flutter/material.dart';
import '../../services/app_state.dart';

class OwnerHistoryScreen extends StatelessWidget {
  const OwnerHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState(),
      builder: (context, _) {
        final state = AppState();
        final theme = Theme.of(context).colorScheme;
        final history = state.servedTickets;

        return Scaffold(
          backgroundColor: theme.surfaceContainerLow,
          appBar: AppBar(
            title: const Text('Service History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
          ),
          body: history.isEmpty
              ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(Icons.history, size: 64, color: theme.onSurfaceVariant.withOpacity(0.3)),
                  const SizedBox(height: 16),
                  Text('No history yet', style: TextStyle(color: theme.onSurfaceVariant)),
                ]))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: history.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final person = history[index];
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [BoxShadow(color: Color(0x0f1b1b1d), blurRadius: 16, offset: Offset(0, 2))],
                      ),
                      child: Row(children: [
                        Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(color: theme.secondaryContainer, borderRadius: BorderRadius.circular(12)),
                          alignment: Alignment.center,
                          child: Icon(Icons.check_circle, color: theme.secondary, size: 24),
                        ),
                        const SizedBox(width: 14),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(person.name, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold)),
                          Text(person.type, style: TextStyle(fontSize: 12, color: theme.onSurfaceVariant)),
                        ])),
                        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                          const Text('SERVED', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.green, letterSpacing: 0.5)),
                          Text('2 mins ago', style: TextStyle(fontSize: 11, color: theme.onSurfaceVariant)),
                        ]),
                      ]),
                    );
                  },
                ),
        );
      },
    );
  }
}
