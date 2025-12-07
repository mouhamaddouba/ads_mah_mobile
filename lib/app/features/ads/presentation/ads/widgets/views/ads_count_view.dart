import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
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

    return AppSkeletonizerWidget(
      isLoading: isLoadingAdViewModels,
      child: AppTextWidget(
        '${isWithAutomaticAdsCount ? viewModelsLength : adsCount ?? -1} ${context.localization.classifiedAdsCount}',
      ),
    );
  }
}