import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:flutter/material.dart';

/// Soft tonal pill used as the action of an empty state.
class FavoriteAdsEmptyActionWidget extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const FavoriteAdsEmptyActionWidget({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppPressable(
      onTap: onTap,
      child: Container(
        height: 46,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: scheme.primary.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(23),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: scheme.primary),
            const SizedBox(width: 8),
            Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: scheme.primary)),
          ],
        ),
      ),
    );
  }
}
