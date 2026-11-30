import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:salapify/core/theme/app_colors.dart';

class AuthBackground extends StatelessWidget {
  const AuthBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExt>()!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(gradient: colors.backgroundGradient),
      child: Stack(
        children: [
          Positioned(
            top: -70,
            left: -70,
            child: _Blob(
              size: 300,
              color: colors.primary.withValues(alpha: isDark ? 0.20 : 0.30),
            ),
          ),
          Positioned(
            top: 260,
            right: -110,
            child: _Blob(
              size: 240,
              color: colors.primary.withValues(alpha: isDark ? 0.14 : 0.22),
              delay: 800.ms,
            ),
          ),
          Positioned(
            bottom: -110,
            left: -40,
            child: _Blob(
              size: 320,
              color: colors.primary.withValues(alpha: isDark ? 0.18 : 0.26),
              delay: 1600.ms,
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({
    required this.size,
    required this.color,
    this.delay = Duration.zero,
  });

  final double size;
  final Color color;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      )
          .animate(delay: delay, onPlay: (c) => c.repeat(reverse: true))
          .scaleXY(end: 1.1, duration: 5.seconds, curve: Curves.easeInOut)
          .moveY(end: -16, duration: 5.seconds, curve: Curves.easeInOut),
    );
  }
}