import 'dart:math' as math;
import 'dart:ui';

import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';
import 'package:flutter/material.dart';

/// The logo of the auth screens. It arrives as a drop of pistachio ink that blooms into a
/// soft halo, the mark settles inside it, and then it keeps floating on a slow breath.
class AuthLogoWidget extends StatefulWidget {
  final double size;

  const AuthLogoWidget({
    super.key,
    this.size = 84,
  });

  @override
  State<AuthLogoWidget> createState() => _AuthLogoWidgetState();
}

class _AuthLogoWidgetState extends State<AuthLogoWidget> with TickerProviderStateMixin {
  late final AnimationController _intro = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100))..forward();
  late final AnimationController _float = AnimationController(vsync: this, duration: const Duration(milliseconds: 4200))..repeat();

  @override
  void dispose() {
    _intro.dispose();
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final size = widget.size;

    return AnimatedBuilder(
      animation: Listenable.merge([_intro, _float]),
      builder: (context, _) {
        final t = _intro.value;
        final bloom = AppMotion.emphasizedDecelerate.transform((t / 0.7).clamp(0.0, 1.0));
        final mark = AppMotion.softBack.transform(((t - 0.25) / 0.75).clamp(0.0, 1.0));
        final wave = math.sin(_float.value * 2 * math.pi);
        final sigma = (1 - mark) * 8;

        return SizedBox(
          width: size * 1.5,
          height: size * 1.5,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Ink halo
              Transform.scale(
                scale: (0.15 + 0.85 * bloom) * (1 + 0.04 * wave),
                child: Container(
                  width: size * 1.45,
                  height: size * 1.45,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        scheme.primary.withValues(alpha: 0.20 * (1 - bloom * 0.45)),
                        scheme.primary.withValues(alpha: 0.06),
                        scheme.primary.withValues(alpha: 0),
                      ],
                      stops: const [0, 0.6, 1],
                    ),
                  ),
                ),
              ),
              // Mark
              Transform.translate(
                offset: Offset(0, -4 * wave * mark),
                child: Transform.scale(
                  scale: 0.6 + 0.4 * mark,
                  child: Opacity(
                    opacity: mark.clamp(0.0, 1.0),
                    child: ImageFiltered(
                      enabled: sigma > 0.3,
                      imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
                      child: Container(
                        width: size,
                        height: size,
                        padding: EdgeInsets.all(size * 0.14),
                        decoration: BoxDecoration(
                          // The mark has a black car: keep its tile light in dark mode too
                          color: Theme.of(context).brightness == Brightness.dark ? const Color(0xFFF6F2EA) : scheme.surface,
                          borderRadius: BorderRadius.circular(size * 0.32),
                          border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
                          boxShadow: [
                            BoxShadow(
                              color: scheme.primary.withValues(alpha: 0.12),
                              blurRadius: 24,
                              offset: Offset(0, 10 + 3 * wave),
                            ),
                          ],
                        ),
                        child: Image.asset(AppAssets.getInstance().logoColored, fit: BoxFit.contain),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
