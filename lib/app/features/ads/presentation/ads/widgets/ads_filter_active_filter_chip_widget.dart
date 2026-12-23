import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:flutter/material.dart';

/// One active filter: a tinted capsule with its label and a small close button.
/// Tapping the label opens the filter, tapping the cross removes just this filter.
class AdsFilterActiveFilterChipWidget extends StatelessWidget {
  final String activeFilter;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;
  final bool isClearAll;

  const AdsFilterActiveFilterChipWidget({
    super.key,
    required this.activeFilter,
    this.onTap,
    this.onRemove,
    this.isClearAll = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final ink = isClearAll ? scheme.onSurface.withValues(alpha: 0.6) : scheme.primary;

    return AppPressable(
      onTap: onTap,
      pressedScale: 0.95,
      child: Container(
        height: 34,
        padding: EdgeInsetsDirectional.fromSTEB(12, 0, onRemove == null ? 12 : 4, 0),
        decoration: BoxDecoration(
          color: isClearAll ? Colors.transparent : scheme.primary.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: isClearAll ? scheme.onSurface.withValues(alpha: 0.12) : scheme.primary.withValues(alpha: 0.16)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 220),
              child: Text(
                activeFilter,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12.5, height: 1.2, fontWeight: FontWeight.w700, color: ink),
              ),
            ),
            if (onRemove != null)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onRemove,
                child: Padding(
                  padding: const EdgeInsets.all(5),
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(color: ink.withValues(alpha: 0.14), shape: BoxShape.circle),
                    child: Icon(Icons.close_rounded, size: 13, color: ink),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
