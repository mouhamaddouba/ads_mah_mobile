import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:flutter/material.dart';

/// Main action of the auth screens. Springs under the finger, and while [loading] it
/// draws itself in into a round pebble with a turning arc, then opens again.
class AuthPrimaryButtonWidget extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool disabled;
  final bool loading;
  final bool tonal;
  final IconData? icon;

  const AuthPrimaryButtonWidget({
    super.key,
    required this.label,
    this.onPressed,
    this.disabled = false,
    this.loading = false,
    this.tonal = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final background = tonal ? scheme.onSurface.withValues(alpha: 0.06) : scheme.primary;
    final ink = tonal ? scheme.onSurface : scheme.onPrimary;
    const height = 56.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final full = constraints.maxWidth.isFinite ? constraints.maxWidth : 320.0;
        return Center(
          child: AppPressable(
            onTap: disabled || loading ? null : onPressed,
            child: AnimatedOpacity(
              duration: AppMotion.medium,
              opacity: disabled ? 0.42 : 1,
              child: AnimatedContainer(
                duration: AppMotion.slow,
                curve: AppMotion.emphasized,
                width: loading ? height : full,
                height: height,
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(height / 2),
                  boxShadow: tonal || disabled
                      ? null
                      : [
                          BoxShadow(
                            color: scheme.primary.withValues(alpha: 0.28),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                ),
                alignment: Alignment.center,
                child: AnimatedSwitcher(
                  duration: AppMotion.medium,
                  switchInCurve: AppMotion.emphasized,
                  switchOutCurve: AppMotion.emphasizedAccelerate,
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(scale: Tween(begin: 0.7, end: 1.0).animate(animation), child: child),
                  ),
                  child: loading
                      ? SizedBox(
                          key: const ValueKey('loading'),
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2.4, strokeCap: StrokeCap.round, color: ink),
                        )
                      : FittedBox(
                          key: const ValueKey('label'),
                          fit: BoxFit.scaleDown,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  label,
                                  maxLines: 1,
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: ink),
                                ),
                                if (icon != null) ...[
                                  const SizedBox(width: 8),
                                  Icon(icon, size: 18, color: ink),
                                ],
                              ],
                            ),
                          ),
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
