import 'package:flutter/material.dart';
import '../../services/app_state.dart';

class OwnerSettingsScreen extends StatelessWidget {
  const OwnerSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState(),
      builder: (context, _) {
        final state = AppState();
        final theme = Theme.of(context).colorScheme;
        final stall = state.stalls[0];

        return Scaffold(
          backgroundColor: theme.surfaceContainerLow,
          appBar: AppBar(
            title: const Text('Stall Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Profile Section
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [BoxShadow(color: Color(0x0f1b1b1d), blurRadius: 16, offset: Offset(0, 2))],
                ),
                child: Row(children: [
                  Container(
                    width: 64, height: 64,
                    decoration: BoxDecoration(color: theme.primaryContainer, borderRadius: BorderRadius.circular(16)),
                    alignment: Alignment.center,
                    child: const Text('🖥️', style: TextStyle(fontSize: 32)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(stall['name'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(stall['category'], style: TextStyle(color: theme.onSurfaceVariant, fontSize: 13)),
                  ])),
                  IconButton(onPressed: () {}, icon: Icon(Icons.edit, color: theme.primary)),
                ]),
              ),
              const SizedBox(height: 24),

              Text('STALL OPERATIONS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.2, color: theme.onSurfaceVariant)),
              const SizedBox(height: 12),
              
              _buildSettingItem(
                icon: Icons.power_settings_new,
                title: 'Stall Status',
                subtitle: stall['status'] == 'ACCEPTING' ? 'Currently Open' : 'Currently Closed',
                trailing: Switch(
                  value: stall['status'] == 'ACCEPTING',
                  onChanged: (val) => state.updateStallStatus(val ? 'ACCEPTING' : 'CLOSED'),
                  activeColor: theme.primary,
                ),
              ),
              const SizedBox(height: 10),
              
              _buildSettingItem(
                icon: Icons.timer_outlined,
                title: 'Wait Time Per Person',
                subtitle: 'Current: ${stall['waitTime']}',
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  IconButton(onPressed: () => state.updateWaitTime(int.parse(stall['waitTime'].replaceAll('m', '')) - 1), icon: const Icon(Icons.remove_circle_outline)),
                  IconButton(onPressed: () => state.updateWaitTime(int.parse(stall['waitTime'].replaceAll('m', '')) + 1), icon: const Icon(Icons.add_circle_outline)),
                ]),
              ),
              
              const SizedBox(height: 24),
              Text('ANALYTICS & REPORTS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.2, color: theme.onSurfaceVariant)),
              const SizedBox(height: 12),
              
              _buildSettingItem(icon: Icons.bar_chart, title: 'Queue Analytics', subtitle: 'Peak hours, average wait times'),
              const SizedBox(height: 10),
              _buildSettingItem(icon: Icons.file_download_outlined, title: 'Export History', subtitle: 'Download .csv of today\'s served tickets'),
              
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: TextButton.icon(
                  onPressed: () {
                    state.logout();
                    Navigator.pushReplacementNamed(context, '/');
                  },
                  icon: const Icon(Icons.logout, color: Colors.red),
                  label: const Text('Log Out', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
              ),
            ]),
          ),
        );
      },
    );
  }

  Widget _buildSettingItem({required IconData icon, required String title, required String subtitle, Widget? trailing}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Color(0x081b1b1d), blurRadius: 10, offset: Offset(0, 2))],
      ),
      child: Row(children: [
        Icon(icon, color: const Color(0xff414755), size: 22),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          Text(subtitle, style: const TextStyle(fontSize: 11.5, color: Colors.grey)),
        ])),
        if (trailing != null) trailing else const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
      ]),
    );
  }
}
