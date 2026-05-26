import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/app_dimensions.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double blur;
  final double opacity;
  final BorderRadius? borderRadius;

  const GlassCard({
    super.key,
    required this.child,
    this.blur = 10,
    this.opacity = 0.1,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Dark mode: subtle white frost.  Light mode: white card with soft border.
    final fillColor = isDark
        ? Colors.white.withValues(alpha: opacity)          // e.g. 0.15 → faint frost
        : Colors.white.withValues(alpha: opacity);         // e.g. 0.85 → opaque white card

    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.15)
        : Colors.black.withValues(alpha: 0.06);

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(AppDimensions.radiusLg),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          decoration: BoxDecoration(
            color: fillColor,
            borderRadius: borderRadius ?? BorderRadius.circular(AppDimensions.radiusLg),
            border: Border.all(color: borderColor, width: 1.0),
          ),
          child: child,
        ),
      ),
    );
  }
}
