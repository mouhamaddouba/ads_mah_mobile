import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:flutter/material.dart';

/// Soft capsule button of the ads toolbars (filter, sort). When [badge] is above zero the
/// pill tints and a saffron count springs onto its corner.
class AdsToolbarPillWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final int badge;
  final bool showChevron;
  final VoidCallback? onTap;

  const AdsToolbarPillWidget({
    super.key,
    required this.icon,
    required this.label,
    this.badge = 0,
    this.showChevron = false,
    this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final active = badge > 0;

    return AppPressable(
      onTap: onTap,
      pressedScale: 0.95,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AnimatedContainer(
            duration: AppMotion.medium,
            curve: AppMotion.emphasized,
            height: 42,
            padding: const EdgeInsetsDirectional.fromSTEB(14, 0, 16, 0),
            decoration: BoxDecoration(
              color: active ? scheme.primary.withValues(alpha: 0.10) : scheme.surface,
              borderRadius: BorderRadius.circular(21),
              border: Border.all(
                color: active ? scheme.primary.withValues(alpha: 0.35) : scheme.onSurface.withValues(alpha: 0.08),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 18, color: active ? scheme.primary : scheme.onSurface.withValues(alpha: 0.7)),
                const SizedBox(width: 7),
                Flexible(
                  child: AnimatedSwitcher(
                    duration: AppMotion.medium,
                    switchInCurve: AppMotion.emphasizedDecelerate,
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween(begin: const Offset(0, 0.5), end: Offset.zero).animate(animation),
                        child: child,
                      ),
                    ),
                    child: Text(
                      label,
                      key: ValueKey(label),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.5,
                        height: 1.2,
                        fontWeight: FontWeight.w700,
                        color: active ? scheme.primary : scheme.onSurface,
                      ),
                    ),
                  ),
                ),
                if (showChevron) ...[
                  const SizedBox(width: 4),
                  Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: scheme.onSurface.withValues(alpha: 0.45)),
                ],
              ],
            ),
          ),
          PositionedDirectional(
            top: -5,
            end: -4,
            child: AnimatedScale(
              scale: active ? 1 : 0,
              duration: AppMotion.slow,
              curve: AppMotion.softBack,
              child: Container(
                constraints: const BoxConstraints(minWidth: 20),
                height: 20,
                padding: const EdgeInsets.symmetric(horizontal: 5),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: scheme.tertiary,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Theme.of(context).scaffoldBackgroundColor, width: 2),
                ),
                child: Text(
                  '${badge.clamp(0, 99)}',
                  style: const TextStyle(fontSize: 10.5, height: 1.1, fontWeight: FontWeight.w800, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
