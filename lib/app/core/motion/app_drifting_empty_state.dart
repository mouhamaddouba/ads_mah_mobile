import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'app_settle_in.dart';

/// Calm empty state: an icon tile floats over a soft halo, its shadow breathing below it while
/// a few motes drift around, then a title, a line of help and an optional action.
class AppDriftingEmptyState extends StatefulWidget {
  final IconData icon;
  final String title;
  final String? message;
  final Widget? action;
  final Color? tint;
  final double size;

  const AppDriftingEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.action,
    this.tint,
    this.size = 150,
  });

  @override
  State<AppDriftingEmptyState> createState() => _AppDriftingEmptyStateState();
}

class _AppDriftingEmptyStateState extends State<AppDriftingEmptyState> with SingleTickerProviderStateMixin {
  late final AnimationController _loop = AnimationController(vsync: this, duration: const Duration(milliseconds: 4200))..repeat();

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tint = widget.tint ?? scheme.primary;
    final size = widget.size;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppSettleIn(
          child: SizedBox(
            width: size * 1.3,
            height: size,
            child: AnimatedBuilder(
              animation: _loop,
              builder: (context, _) {
                final p = _loop.value * 2 * math.pi;
                final lift = math.sin(p) * 7;
                final tilt = math.sin(p + 0.8) * 0.05;
                return CustomPaint(
                  painter: _HaloPainter(t: _loop.value, tint: tint, motes: scheme.tertiary),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Breathing shadow
                      Positioned(
                        bottom: size * 0.12,
                        child: Container(
                          width: size * (0.42 - lift / 160),
                          height: 10,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: scheme.onSurface.withValues(alpha: 0.06 + (lift + 7) / 400),
                          ),
                        ),
                      ),
                      Transform.translate(
                        offset: Offset(0, lift - 8),
                        child: Transform.rotate(
                          angle: tilt,
                          child: Container(
                            width: size * 0.46,
                            height: size * 0.46,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(size * 0.15),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color.lerp(tint, Colors.white, 0.18)!,
                                  Color.lerp(tint, scheme.tertiary, 0.35)!,
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: tint.withValues(alpha: 0.28),
                                  blurRadius: 22,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Icon(widget.icon, size: size * 0.22, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 10),
        AppSettleIn(
          index: 2,
          child: Text(
            widget.title,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, height: 1.35, fontWeight: FontWeight.w800, color: scheme.onSurface),
          ),
        ),
        if (widget.message != null) ...[
          const SizedBox(height: 6),
          AppSettleIn(
            index: 3,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Text(
                widget.message!,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13.5, height: 1.55, color: scheme.onSurface.withValues(alpha: 0.55)),
              ),
            ),
          ),
        ],
        if (widget.action != null) ...[
          const SizedBox(height: 18),
          AppSettleIn(index: 4, child: widget.action!),
        ],
      ],
    );
  }
}

class _HaloPainter extends CustomPainter {
  final double t;
  final Color tint;
  final Color motes;

  _HaloPainter({
    required this.t,
    required this.tint,
    required this.motes,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.45);
    final r = size.height * 0.42;
    canvas.drawCircle(center, r, Paint()..color = tint.withValues(alpha: 0.07));
    canvas.drawCircle(
      center,
      r * (0.72 + 0.03 * math.sin(t * 2 * math.pi)),
      Paint()..color = tint.withValues(alpha: 0.06),
    );

    // Motes drifting on slow ellipses, each at its own pace
    for (var i = 0; i < 4; i++) {
      final speed = i.isEven ? 1.0 : -1.0;
      final a = (t * speed + i / 4) * 2 * math.pi;
      final rx = r * (1.05 + 0.12 * i);
      final ry = r * (0.62 + 0.05 * i);
      final p = center + Offset(math.cos(a) * rx * 0.9, math.sin(a) * ry);
      final color = i.isEven ? motes : tint;
      final alpha = 0.35 + 0.25 * math.sin(a * 2).abs();
      canvas.drawCircle(p, 2.6 + (i % 2), Paint()..color = color.withValues(alpha: alpha));
    }
  }

  @override
  bool shouldRepaint(covariant _HaloPainter oldDelegate) => oldDelegate.t != t || oldDelegate.tint != tint;
}
