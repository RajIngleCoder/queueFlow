import 'package:flutter/material.dart';
import 'status_chip.dart';

class StallCard extends StatefulWidget {
  final String title;
  final String waitTime;
  final int lineCount;
  final String icon;
  final Color bgColor;
  final String status;
  final String category;
  final String statusType;
  final VoidCallback onTap;
  final VoidCallback onJoin;

  const StallCard({
    super.key,
    required this.title,
    required this.waitTime,
    required this.lineCount,
    required this.icon,
    required this.bgColor,
    required this.status,
    required this.category,
    required this.statusType,
    required this.onTap,
    required this.onJoin,
  });

  @override
  State<StallCard> createState() => _StallCardState();
}

class _StallCardState extends State<StallCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 100));
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.98).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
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
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: widget.bgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(widget.icon, style: const TextStyle(fontSize: 22)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: TextStyle(
                        fontSize: 14.4, // ~0.9rem
                        fontWeight: FontWeight.bold,
                        color: theme.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        StatusChip(label: widget.status, statusType: widget.statusType),
                        const SizedBox(width: 8),
                        Text(
                          widget.category.toUpperCase(),
                          style: TextStyle(
                            fontSize: 10, // ~0.65rem
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.8,
                            color: theme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.schedule, size: 14, color: theme.onSurfaceVariant),
                        const SizedBox(width: 4),
                        Text(
                          widget.waitTime,
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: theme.onSurfaceVariant),
                        ),
                        const SizedBox(width: 12),
                        Icon(Icons.groups, size: 14, color: theme.onSurfaceVariant),
                        const SizedBox(width: 4),
                        Text(
                          '${widget.lineCount} in line',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: theme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              TextButton(
                onPressed: widget.onJoin,
                style: TextButton.styleFrom(
                  backgroundColor: widget.statusType == 'waiting' ? const Color(0xfff1c100) : theme.secondaryContainer,
                  foregroundColor: widget.statusType == 'waiting' ? const Color(0xff4f3d00) : theme.onSecondaryContainer,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                ),
                child: const Text('Join', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
