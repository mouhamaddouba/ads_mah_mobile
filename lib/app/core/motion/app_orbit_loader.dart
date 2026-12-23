import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Loading indicator: three beads chase each other on an orbit that slowly breathes,
/// leaving a fading comet tail. Calm enough to sit on any screen.
class AppOrbitLoader extends StatefulWidget {
  final double size;
  final Color? color;

  const AppOrbitLoader({
    super.key,
    this.size = 40,
    this.color,
  });

  @override
  State<AppOrbitLoader> createState() => _AppOrbitLoaderState();
}

class _AppOrbitLoaderState extends State<AppOrbitLoader> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? Theme.of(context).colorScheme.primary;
    return RepaintBoundary(
      child: SizedBox.square(
        dimension: widget.size,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => CustomPaint(
            painter: _OrbitPainter(t: _controller.value, color: color),
          ),
        ),
      ),
    );
  }
}

class _OrbitPainter extends CustomPainter {
  final double t;
  final Color color;

  _OrbitPainter({
    required this.t,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final breathe = 0.5 + 0.5 * math.sin(t * math.pi * 2);
    final radius = size.shortestSide * (0.30 + 0.06 * breathe);
    final bead = size.shortestSide * 0.085;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.shortestSide * 0.03
        ..color = color.withValues(alpha: 0.12),
    );

    for (var i = 0; i < 3; i++) {
      // Each bead eases differently so they bunch up and spread apart
      final phase = (t + i * 0.12) % 1.0;
      final eased = Curves.easeInOutCubic.transform(phase);
      final angle = eased * math.pi * 2 - math.pi / 2;

      // Comet tail
      const tailSteps = 7;
      for (var s = tailSteps; s >= 1; s--) {
        final tp = (phase - s * 0.012).clamp(0.0, 1.0);
        final ta = Curves.easeInOutCubic.transform(tp) * math.pi * 2 - math.pi / 2;
        canvas.drawCircle(
          center + Offset(math.cos(ta), math.sin(ta)) * radius,
          bead * (1 - s / (tailSteps + 2)),
          Paint()..color = color.withValues(alpha: 0.10 * (1 - s / tailSteps) * (1 - i * 0.2)),
        );
      }

      canvas.drawCircle(
        center + Offset(math.cos(angle), math.sin(angle)) * radius,
        bead * (1 - i * 0.18),
        Paint()..color = color.withValues(alpha: 1 - i * 0.28),
      );
    }
  }

  @override
  bool shouldRepaint(_OrbitPainter oldDelegate) => oldDelegate.t != t || oldDelegate.color != color;
}
