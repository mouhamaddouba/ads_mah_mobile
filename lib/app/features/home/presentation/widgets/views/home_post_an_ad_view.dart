import 'dart:math' as math;

import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/home_controller_provider.dart';
import '../../values/home_texts.dart';

/// "Sell it" card: deep pistachio ink with slowly orbiting price tags behind the text.
class HomePostAnAdView extends ConsumerStatefulWidget {
  const HomePostAnAdView({
    super.key,
  });

  @override
  ConsumerState<HomePostAnAdView> createState() => _HomePostAnAdViewState();
}

class _HomePostAnAdViewState extends ConsumerState<HomePostAnAdView> with SingleTickerProviderStateMixin {
  late final AnimationController _orbit = AnimationController(vsync: this, duration: const Duration(seconds: 14))..repeat();

  @override
  void dispose() {
    _orbit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final texts = HomeTexts.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? const Color(0xFF1F4A3B) : scheme.primary;

    void publish() => ref.read(homeControllerProvider.notifier).toPublishAd();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: AppPressable(
        onTap: publish,
        pressedScale: 0.98,
        child: Container(
          height: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [ink, Color.lerp(ink, Colors.black, 0.35)!],
            ),
            boxShadow: [
              BoxShadow(color: ink.withValues(alpha: 0.3), blurRadius: 24, offset: const Offset(0, 12)),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Stack(
              children: [
                // Orbiting tags
                PositionedDirectional(
                  end: -30,
                  top: -20,
                  width: 190,
                  height: 190,
                  child: AnimatedBuilder(
                    animation: _orbit,
                    builder: (context, _) => CustomPaint(
                      painter: _TagsPainter(t: _orbit.value, accent: scheme.tertiary),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(20, 18, 140, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        texts.sellTitle,
                        maxLines: 2,
                        style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800, height: 1.3),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        texts.sellSubtitle,
                        maxLines: 2,
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.72), fontSize: 12, height: 1.35),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsetsDirectional.fromSTEB(12, 7, 14, 7),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.add_rounded, size: 18, color: ink),
                            const SizedBox(width: 4),
                            Text(
                              context.localization.publishAnAd,
                              style: TextStyle(color: ink, fontWeight: FontWeight.w800, fontSize: 13, height: 1.2),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TagsPainter extends CustomPainter {
  final double t;
  final Color accent;

  _TagsPainter({
    required this.t,
    required this.accent,
  });

  void _tag(Canvas canvas, Offset c, double size, double angle, Color color) {
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(angle);
    final w = size * 1.6;
    final h = size;
    final path = Path()
      ..moveTo(-w / 2 + h * 0.35, -h / 2)
      ..lineTo(w / 2, -h / 2)
      ..lineTo(w / 2, h / 2)
      ..lineTo(-w / 2 + h * 0.35, h / 2)
      ..lineTo(-w / 2, 0)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
    canvas.drawCircle(Offset(-w / 2 + h * 0.42, 0), h * 0.12, Paint()..color = Colors.white.withValues(alpha: 0.85));
    canvas.restore();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = Colors.white.withValues(alpha: 0.14);
    canvas.drawCircle(c, size.width * 0.32, ring);
    canvas.drawCircle(c, size.width * 0.46, ring);
    final a = t * math.pi * 2;
    _tag(canvas, c + Offset(math.cos(a), math.sin(a)) * size.width * 0.32, 26, a + 0.6, accent);
    _tag(canvas, c + Offset(math.cos(-a * 0.7 + 2), math.sin(-a * 0.7 + 2)) * size.width * 0.46, 20, -a + 1.2, Colors.white.withValues(alpha: 0.9));
    _tag(canvas, c + Offset(math.cos(a + 3.6), math.sin(a + 3.6)) * size.width * 0.32, 16, a * 1.3, Colors.white.withValues(alpha: 0.35));
  }

  @override
  bool shouldRepaint(_TagsPainter oldDelegate) => oldDelegate.t != t;
}
