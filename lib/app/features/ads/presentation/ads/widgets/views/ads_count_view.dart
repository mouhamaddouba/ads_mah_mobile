import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_rolling_number.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_controller_provider.dart';

class AdsCountView extends ConsumerWidget {
  const AdsCountView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingAdViewModels = ref.watch(
      adsControllerProvider.select(
        (value) => value.isLoadingAdViewModels,
      ),
    );

    final adsCount = ref.watch(
      adsControllerProvider.select(
        (value) => value.adsCount,
      ),
    );

    final isWithAutomaticAdsCount = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithAutomaticAdsCount,
      ),
    );

    final viewModelsLength = ref.watch(
      adsControllerProvider.select(
        (value) => value.viewModels.length,
      ),
    );

    final scheme = Theme.of(context).colorScheme;
    final count = isWithAutomaticAdsCount ? viewModelsLength : adsCount ?? 0;
    final style = TextStyle(fontSize: 13, height: 1.4, fontWeight: FontWeight.w600, color: scheme.onSurface.withValues(alpha: 0.5));

    return AnimatedOpacity(
      duration: AppMotion.medium,
      opacity: isLoadingAdViewModels ? 0.35 : 1,
      child: Row(
        children: [
          AppRollingNumber(
            value: count,
            style: style.copyWith(fontWeight: FontWeight.w800, color: scheme.onSurface.withValues(alpha: 0.75)),
          ),
          Text(' ${context.localization.classifiedAdsCount}', style: style),
        ],
      ),
    );
  }
}
