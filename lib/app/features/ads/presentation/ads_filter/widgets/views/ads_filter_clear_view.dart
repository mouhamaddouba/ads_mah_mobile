import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../ads_search/values/search_texts.dart';
import '../../providers/ads_filter_controller_provider.dart';

/// Quiet text button that resets every choice in the filter sheet.
class AdsFilterClearView extends ConsumerWidget {
  const AdsFilterClearView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    return AppPressable(
      pressedScale: 0.94,
      onTap: () => ref.read(adsFilterControllerProvider.notifier).clear(),
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: scheme.onSurface.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          SearchTexts.of(context).resetAll,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: scheme.onSurface.withValues(alpha: 0.7)),
        ),
      ),
    );
  }
}
