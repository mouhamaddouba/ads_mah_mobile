import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:flutter/material.dart';

/// A choice in the filter sheet. Selecting it fills the capsule with ink and a check grows in
/// at its start, pushing the label over.
class AdsFilterChoiceChipWidget extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  const AdsFilterChoiceChipWidget({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    return AppPressable(
      onTap: onTap,
      pressedScale: 0.94,
      child: AnimatedContainer(
        duration: AppMotion.medium,
        curve: AppMotion.emphasized,
        height: 40,
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: selected ? scheme.primary : scheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? scheme.primary : scheme.onSurface.withValues(alpha: 0.10)),
          boxShadow: selected
              ? [BoxShadow(color: scheme.primary.withValues(alpha: 0.25), blurRadius: 12, offset: const Offset(0, 4))]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSize(
              duration: AppMotion.medium,
              curve: AppMotion.softBack,
              child: selected
                  ? Padding(
                      padding: const EdgeInsetsDirectional.only(end: 6),
                      child: Icon(Icons.check_rounded, size: 16, color: scheme.onPrimary),
                    )
                  : icon != null
                      ? Padding(
                          padding: const EdgeInsetsDirectional.only(end: 6),
                          child: Icon(icon, size: 16, color: scheme.onSurface.withValues(alpha: 0.55)),
                        )
                      : const SizedBox.shrink(),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.2,
                fontWeight: FontWeight.w700,
                color: selected ? scheme.onPrimary : scheme.onSurface.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
