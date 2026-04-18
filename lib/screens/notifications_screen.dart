import 'package:flutter/material.dart';
import '../core/mock_data.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    
    // Group notifications by 'Today' and 'Yesterday' simply based on isYesterday flag
    final todayNotifs = MockData.notifications.where((n) => n['isYesterday'] != true).toList();
    final yesterdayNotifs = MockData.notifications.where((n) => n['isYesterday'] == true).toList();

    return Scaffold(
      backgroundColor: theme.surfaceContainerLow,
      appBar: AppBar(
        title: const Text('Notifications', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        leading: const SizedBox.shrink(),
        leadingWidth: 0,
        actions: [
          IconButton(icon: const Icon(Icons.more_vert), onPressed: (){}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xffe8f0fb), Color(0xffd0e4ff)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: theme.primary,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x4d0058bc),
                          blurRadius: 24,
                          offset: Offset(0, 8),
                        )
                      ],
                    ),
                    child: const Icon(Icons.notifications_active, color: Colors.white),
                  ),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '3 New Alerts',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: theme.primary),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Stay on top of your queue status',
                        style: TextStyle(fontSize: 12.5, color: theme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            _buildSectionLabel('Today', theme),
            _buildNotifList(todayNotifs, theme),
            
            _buildSectionLabel('Yesterday', theme),
            _buildNotifList(yesterdayNotifs, theme),
            
            // Settings Card
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(color: Color(0x0f1b1b1d), blurRadius: 16, offset: Offset(0, 2))
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Notification Settings', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: theme.onSurface)),
                  const SizedBox(height: 4),
                  Text(
                    'Manage how and when you receive updates about your queue status.',
                    style: TextStyle(fontSize: 12.5, color: theme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: (){},
                    style: TextButton.styleFrom(
                      backgroundColor: theme.primary.withOpacity(0.08),
                      foregroundColor: theme.primary,
                    ),
                    child: const Text('Edit Preferences'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String text, ColorScheme theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 10.8,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.28,
          color: theme.onSurfaceVariant,
        ),
      ),
    );
  }

  Widget _buildNotifList(List<Map<String, dynamic>> items, ColorScheme theme) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final n = items[index];
        final isUnread = n['isUnread'] == true;
        
        IconData iconData = Icons.info;
        Color iconColor = theme.outline;
        Color bgIconColor = theme.surfaceContainer;
        
        switch (n['colorType']) {
          case 'primary':
            iconData = Icons.speed;
            iconColor = theme.primary;
            bgIconColor = theme.primary.withOpacity(0.1);
            break;
          case 'secondary':
            iconData = Icons.trending_down;
            iconColor = theme.secondary;
            bgIconColor = theme.secondary.withOpacity(0.1);
            break;
          case 'tertiary':
            iconData = Icons.shopping_bag;
            iconColor = theme.tertiary;
            bgIconColor = theme.tertiary.withOpacity(0.1);
            break;
        }
        
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isUnread ? theme.primary.withOpacity(0.03) : Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(color: Color(0x0f1b1b1d), blurRadius: 16, offset: Offset(0, 2))
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: bgIconColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Icon(iconData, color: iconColor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (isUnread) ...[
                          Container(width: 6, height: 6, decoration: BoxDecoration(color: theme.primary, shape: BoxShape.circle)),
                          const SizedBox(width: 8),
                        ],
                        Text(
                          n['title'],
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: theme.onSurface)
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Text(n['time'], style: TextStyle(fontSize: 11.2, color: theme.onSurfaceVariant)),
                    ),
                    Text(
                      n['text'],
                      style: TextStyle(fontSize: 12.5, color: theme.onSurfaceVariant, height: 1.4),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
