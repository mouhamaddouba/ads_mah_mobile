import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_motion.dart';

/// Celebrates a toggle (a heart, a follow) the way a seed pod pops.
///
/// When [active] turns on, the child squashes under the thumb, springs past its size and settles,
/// while a thin ring expands and a handful of seeds fly out in two colors and fade. Turning it off
/// only dips the child softly, because undoing something should never feel like a party.
class AppPopBurst extends StatefulWidget {
  final bool active;
  final Widget child;
  final Color? color;
  final Color? secondaryColor;

  /// Diameter of the burst area, centered on the child.
  final double size;
  final bool haptic;

  const AppPopBurst({
    super.key,
    required this.active,
    required this.child,
    this.color,
    this.secondaryColor,
    this.size = 64,
    this.haptic = true,
  });

  @override
  State<AppPopBurst> createState() => _AppPopBurstState();
}

class _AppPopBurstState extends State<AppPopBurst> with TickerProviderStateMixin {
  late final AnimationController _burst = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 760),
  );

  late final AnimationController _dip = AnimationController(
    vsync: this,
    duration: AppMotion.medium,
  );

  // Squash, overshoot, settle
  static final _popScale = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.72).chain(CurveTween(curve: Curves.easeOut)), weight: 14),
    TweenSequenceItem(tween: Tween(begin: 0.72, end: 1.28).chain(CurveTween(curve: Curves.easeOutCubic)), weight: 26),
    TweenSequenceItem(tween: Tween(begin: 1.28, end: 1.0).chain(CurveTween(curve: Curves.elasticOut)), weight: 60),
  ]);

  static final _dipScale = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.84).chain(CurveTween(curve: Curves.easeOut)), weight: 35),
    TweenSequenceItem(tween: Tween(begin: 0.84, end: 1.0).chain(CurveTween(curve: AppMotion.softBack)), weight: 65),
  ]);

  @override
  void didUpdateWidget(covariant AppPopBurst oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active == oldWidget.active) return;
    if (widget.active) {
      if (widget.haptic) HapticFeedback.lightImpact();
      _dip.stop();
      _burst.forward(from: 0);
    } else {
      _burst.stop();
      _burst.value = 0;
      _dip.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _burst.dispose();
    _dip.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = widget.color ?? scheme.error;
    final secondary = widget.secondaryColor ?? scheme.tertiary;

    return AnimatedBuilder(
      animation: Listenable.merge([_burst, _dip]),
      child: widget.child,
      builder: (context, child) {
        final b = _burst.value;
        final d = _dip.value;
        final double scale;
        if (b > 0 && b < 1) {
          scale = _popScale.transform(b);
        } else if (d > 0 && d < 1) {
          scale = _dipScale.transform(d);
        } else {
          scale = 1.0;
        }
        return Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            if (b > 0 && b < 1)
              Positioned(
                child: IgnorePointer(
                  child: CustomPaint(
                    size: Size.square(widget.size),
                    painter: _BurstPainter(t: b, color: color, secondary: secondary),
                  ),
                ),
              ),
            Transform.scale(scale: scale, child: child),
          ],
        );
      },
    );
  }
}

class _BurstPainter extends CustomPainter {
  final double t;
  final Color color;
  final Color secondary;

  _BurstPainter({
    required this.t,
    required this.color,
    required this.secondary,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final maxR = size.shortestSide / 2;

    // Ring: expands quickly and thins out
    final ringT = (t / 0.55).clamp(0.0, 1.0);
    if (ringT < 1) {
      final eased = Curves.easeOutCubic.transform(ringT);
      canvas.drawCircle(
        center,
        maxR * (0.35 + 0.65 * eased),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6 * (1 - eased) + 0.5
          ..color = color.withValues(alpha: 0.55 * (1 - eased)),
      );
    }

    // Seeds: two rings of particles, the outer one slightly rotated and slower
    final seedT = ((t - 0.08) / 0.92).clamp(0.0, 1.0);
    if (seedT <= 0) return;
    final travel = Curves.easeOutQuart.transform(seedT);
    final fade = 1 - Curves.easeIn.transform(seedT);
    const count = 7;
    for (var i = 0; i < count; i++) {
      for (var ring = 0; ring < 2; ring++) {
        final angle = (i / count) * math.pi * 2 - math.pi / 2 + ring * (math.pi / count) * 0.8;
        final distance = maxR * (0.45 + (ring == 0 ? 0.62 : 0.42) * travel);
        final r = (ring == 0 ? 3.2 : 2.3) * (1 - 0.6 * seedT);
        canvas.drawCircle(
          center + Offset(math.cos(angle), math.sin(angle)) * distance,
          r,
          Paint()..color = (ring == 0 ? color : secondary).withValues(alpha: fade),
        );
      }
    }
  }

  @override
  bool shouldRepaint(_BurstPainter oldDelegate) => oldDelegate.t != t || oldDelegate.color != color;
}
