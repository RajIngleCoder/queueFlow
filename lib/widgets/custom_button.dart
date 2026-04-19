import 'package:flutter/material.dart';

enum ButtonType { primary, secondary, ghost, surface, danger }

class CustomButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final IconData? icon;
  final bool isFullWidth;
  final EdgeInsets padding;
  final double fontSize;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = ButtonType.primary,
    this.icon,
    this.isFullWidth = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
    this.fontSize = 16,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.96,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color bgColor = Colors.transparent;
    Color textColor;
    List<BoxShadow>? shadows;
    BoxBorder? border;
    Gradient? gradient;

    final theme = Theme.of(context).colorScheme;
    final isDisabled = widget.onPressed == null;

    switch (widget.type) {
      case ButtonType.primary:
        if (isDisabled) {
          bgColor = theme.onSurface.withOpacity(0.12);
          textColor = theme.onSurface.withOpacity(0.38);
        } else {
          gradient = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [theme.primaryContainer, theme.primary],
          );
          textColor = theme.onPrimary;
          shadows = [
            const BoxShadow(
              color: Color(0x0a1b1b1d),
              blurRadius: 40,
              offset: Offset(0, 12),
            ),
          ];
        }
        break;
      case ButtonType.secondary:
        bgColor = isDisabled
            ? theme.onSurface.withOpacity(0.12)
            : theme.secondaryContainer;
        textColor =
            isDisabled ? theme.onSurface.withOpacity(0.38) : theme.onSecondaryContainer;
        break;
      case ButtonType.ghost:
        bgColor = Colors.transparent;
        textColor =
            isDisabled ? theme.onSurface.withOpacity(0.38) : theme.primary;
        break;
      case ButtonType.surface:
        bgColor = const Color(0xffffffff);
        textColor =
            isDisabled ? theme.onSurface.withOpacity(0.38) : theme.onSurface;
        if (!isDisabled) {
          shadows = [
            const BoxShadow(
              color: Color(0x0f1b1b1d),
              blurRadius: 16,
              offset: Offset(0, 2),
            ),
          ];
        } else {
          bgColor = theme.onSurface.withOpacity(0.05);
        }
        break;
      case ButtonType.danger:
        bgColor = isDisabled
            ? theme.onSurface.withOpacity(0.12)
            : theme.errorContainer;
        textColor = isDisabled ? theme.onSurface.withOpacity(0.38) : theme.error;
        break;
    }

    Widget content = Row(
      mainAxisSize: widget.isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.icon != null) ...[
          Icon(widget.icon, size: widget.fontSize + 4, color: textColor),
          const SizedBox(width: 8),
        ],
        Text(
          widget.text,
          style: TextStyle(
            color: textColor,
            fontSize: widget.fontSize,
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
          ),
        ),
      ],
    );

    return GestureDetector(
      onTapDown: (_) => isDisabled ? null : _controller.forward(),
      onTapUp: (_) {
        if (!isDisabled) {
          _controller.reverse();
          widget.onPressed!();
        }
      },
      onTapCancel: () => isDisabled ? null : _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: widget.isFullWidth ? double.infinity : null,
          padding: widget.padding,
          decoration: BoxDecoration(
            color: gradient == null ? bgColor : null,
            gradient: gradient,
            borderRadius: BorderRadius.circular(9999),
            boxShadow: shadows,
            border: border,
          ),
          child: content,
        ),
      ),
    );
  }
}
