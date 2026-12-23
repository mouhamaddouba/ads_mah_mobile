import 'dart:math' as math;

import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:flutter/material.dart';

/// Switches the theme behind a soft circle of the new paper color that grows out of [origin]
/// (the switch the finger is on), covers the screen, lets the theme change underneath, then
/// dissolves, so day turns into night like ink spreading instead of a hard cut.
class AppSettingsThemeWipe {
  AppSettingsThemeWipe._();

  static bool _running = false;

  static Future<void> run({
    required BuildContext context,
    required Offset origin,
    required Color color,
    required Future<void> Function() onCovered,
  }) async {
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null || _running) {
      await onCovered();
      return;
    }
    _running = true;

    final grow = AnimationController(vsync: overlay, duration: const Duration(milliseconds: 420));
    final fade = AnimationController(vsync: overlay, duration: AppMotion.medium);
    final size = MediaQuery.sizeOf(context);
    final maxRadius = [
      origin,
      origin - Offset(size.width, 0),
      origin - Offset(0, size.height),
      origin - Offset(size.width, size.height),
    ].map((o) => o.distance).reduce(math.max);

    final entry = OverlayEntry(
      builder: (context) => IgnorePointer(
        child: AnimatedBuilder(
          animation: Listenable.merge([grow, fade]),
          builder: (context, _) {
            final t = AppMotion.emphasized.transform(grow.value);
            return Opacity(
              opacity: 1 - Curves.easeOut.transform(fade.value),
              child: CustomPaint(
                size: Size.infinite,
                painter: _WipePainter(center: origin, radius: maxRadius * t, color: color),
              ),
            );
          },
        ),
      ),
    );

    overlay.insert(entry);
    try {
      await grow.forward();
      await onCovered();
      // Let the new theme paint one frame under the cover before it dissolves
      await Future<void>.delayed(const Duration(milliseconds: 60));
      await fade.forward();
    } finally {
      entry.remove();
      grow.dispose();
      fade.dispose();
      _running = false;
    }
  }
}

class _WipePainter extends CustomPainter {
  final Offset center;
  final double radius;
  final Color color;

  _WipePainter({
    required this.center,
    required this.radius,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (radius <= 0) return;
    // A feathered rim so the edge reads as spreading ink, not a hard disc
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [color, color, color.withValues(alpha: 0)],
        stops: const [0, 0.92, 1],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant _WipePainter oldDelegate) => oldDelegate.radius != radius || oldDelegate.color != color;
}
