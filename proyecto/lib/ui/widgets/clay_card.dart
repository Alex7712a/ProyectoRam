import 'package:flutter/material.dart';

class ClayCard extends StatelessWidget {
  const ClayCard({super.key, this.color, required this.child, this.borderRadius});

  final Color? color;
  final Widget child;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = color ?? theme.colorScheme.surface;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(borderRadius ?? 12),
        boxShadow: [
          // Sombra inferior derecha (más oscura)
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.5) : Colors.grey.shade500,
            offset: const Offset(4, 4),
            blurRadius: 8,
            spreadRadius: 1,
          ),
          // Sombra superior izquierda (más clara)
          BoxShadow(
            color: isDark ? Colors.grey.shade800 : Colors.white,
            offset: const Offset(-4, -4),
            blurRadius: 6,
            spreadRadius: 1,
          ),
        ],
      ),
      child: child,
    );
  }
}
