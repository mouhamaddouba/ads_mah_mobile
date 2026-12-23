import 'dart:math' as math;
import 'dart:ui';

import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_orbit_loader.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';
import 'package:ads_mah_mobile/app/providers/app_version_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/splash_controller_provider.dart';

/// Splash intro (about 1.4s): a drop of pistachio ink falls on the paper, blooms into an
/// uneven watercolor stain, the logo surfaces inside the stain, and the name is written
/// in from right to left as if by a pen. Navigation logic is untouched.
class SplashContent extends ConsumerStatefulWidget {
  const SplashContent({
    super.key,
  });

  @override
  ConsumerState<SplashContent> createState() => _SplashContentState();
}

class _SplashContentState extends ConsumerState<SplashContent> with TickerProviderStateMixin {
  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..forward();

  late final AnimationController _breath = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600),
  );

  @override
  void initState() {
    super.initState();
    _intro.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) _breath.repeat();
    });
  }

  @override
  void dispose() {
    _intro.dispose();
    _breath.dispose();
    super.dispose();
  }

  double _seg(double t, double a, double b) => ((t - a) / (b - a)).clamp(0.0, 1.0);

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = context.theme.colorScheme;
    final isLoading = ref.watch(splashControllerProvider.select((value) => value.isLoading));
    final version = ref.watch(appVersionProvider).valueOrNull;

    return AnimatedBuilder(
      animation: Listenable.merge([_intro, _breath]),
      builder: (context, _) {
        final t = _intro.value;
        final fall = AppMotion.emphasizedAccelerate.transform(_seg(t, 0, 0.2));
        final bloom = AppMotion.emphasizedDecelerate.transform(_seg(t, 0.17, 0.75));
        final logo = AppMotion.softBack.transform(_seg(t, 0.28, 0.72));
        final write = Curves.easeInOutCubic.transform(_seg(t, 0.42, 0.82));
        final breath = math.sin(_breath.value * 2 * math.pi);
        final sigma = (1 - logo) * 10;

        return Stack(
          children: [
            // Ink stain
            Positioned.fill(
              child: CustomPaint(
                painter: _InkBloomPainter(
                  fall: fall,
                  bloom: bloom,
                  breath: breath,
                  color: scheme.primary,
                  accent: scheme.tertiary,
                ),
              ),
            ),

            // Logo and name
            Center(
              child: Transform.translate(
                offset: const Offset(0, -18),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Transform.translate(
                      offset: Offset(0, 14 * (1 - logo) - 3 * breath),
                      child: Transform.scale(
                        scale: 0.7 + 0.3 * logo,
                        child: Opacity(
                          opacity: logo.clamp(0.0, 1.0),
                          child: ImageFiltered(
                            enabled: sigma > 0.3,
                            imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
                            child: Image.asset(AppAssets.getInstance().logoColored, width: 132, height: 132),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    // The name, written from right to left
                    ShaderMask(
                      blendMode: BlendMode.dstIn,
                      shaderCallback: (rect) => LinearGradient(
                        begin: Alignment.centerRight,
                        end: Alignment.centerLeft,
                        colors: const [Colors.white, Colors.white, Colors.transparent],
                        stops: [0, write, (write + 0.12).clamp(0.0, 1.0)],
                      ).createShader(rect),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        child: Text(
                          context.localization.appName,
                          style: TextStyle(fontSize: 34, fontWeight: FontWeight.w800, color: scheme.primary, height: 1.5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Quiet footer: loader while initializing, version
            Positioned(
              left: 0,
              right: 0,
              bottom: 48,
              child: Opacity(
                opacity: _seg(t, 0.85, 1),
                child: Column(
                  children: [
                    AnimatedSwitcher(
                      duration: AppMotion.medium,
                      child: isLoading ? AppOrbitLoader(size: 26, color: scheme.primary) : const SizedBox(height: 26),
                    ),
                    const SizedBox(height: 14),
                    if (version != null)
                      Text(
                        '${context.localization.version} $version',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: scheme.onSurface.withValues(alpha: 0.38)),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _InkBloomPainter extends CustomPainter {
  final double fall;
  final double bloom;
  final double breath;
  final Color color;
  final Color accent;

  _InkBloomPainter({
    required this.fall,
    required this.bloom,
    required this.breath,
    required this.color,
    required this.accent,
  });

  Path _blob(Offset c, double r, double phase, {double wobble = 1}) {
    final path = Path();
    const steps = 96;
    for (var i = 0; i <= steps; i++) {
      final a = i / steps * 2 * math.pi;
      final k = 1 +
          wobble *
              (0.04 * math.sin(3 * a + phase) + 0.025 * math.sin(5 * a + phase * 1.7) + 0.014 * math.sin(9 * a - phase * 0.6) + 0.008 * math.sin(14 * a + phase * 2.3));
      final p = c + Offset(math.cos(a), math.sin(a)) * (r * k);
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    return path..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 - 40);

    // The falling drop
    if (bloom < 0.05) {
      final y = center.dy - 160 * (1 - fall);
      final r = 7.0 + 3 * fall;
      final squash = fall > 0.9 ? 1 + (fall - 0.9) * 4 : 1.0;
      canvas.save();
      canvas.translate(center.dx, y);
      canvas.scale(squash, 1 / squash);
      canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: r * 2, height: r * 2.3), Paint()..color = color);
      canvas.restore();
    }

    if (bloom <= 0) return;

    final maxR = size.shortestSide * 0.42;
    final r = maxR * bloom * (1 + 0.015 * breath);
    final phase = 1.3 + bloom * 0.8;

    // Soft outer wash
    canvas.drawPath(
      _blob(center, r * 1.12, phase + 2, wobble: 1.4),
      Paint()
        ..color = color.withValues(alpha: 0.05 * bloom)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18),
    );

    // Body of the stain, denser in the middle at the beginning then thinning out
    final body = _blob(center, r, phase);
    canvas.drawPath(
      body,
      Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: 0.22 * (1 - bloom * 0.5)),
            color.withValues(alpha: 0.09),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: r)),
    );

    // Watercolor rim: pigment collects at the edge
    canvas.drawPath(
      body,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..color = color.withValues(alpha: 0.16 * bloom)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.2),
    );

    // A few satellite droplets thrown out by the splash
    final rnd = math.Random(7);
    for (var i = 0; i < 7; i++) {
      final a = rnd.nextDouble() * 2 * math.pi;
      final d = r * (1.08 + rnd.nextDouble() * 0.25);
      final dr = (2.0 + rnd.nextDouble() * 4) * bloom;
      final c = i == 3 ? accent : color;
      canvas.drawCircle(center + Offset(math.cos(a), math.sin(a)) * d, dr, Paint()..color = c.withValues(alpha: 0.35 * bloom));
    }
  }

  @override
  bool shouldRepaint(covariant _InkBloomPainter old) =>
      old.fall != fall || old.bloom != bloom || old.breath != breath || old.color != color || old.accent != accent;
}
