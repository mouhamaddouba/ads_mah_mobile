import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/ads_controller_provider.dart';

class AdsManageControlsSelectedAdsCountView extends ConsumerWidget {
  const AdsManageControlsSelectedAdsCountView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final currentSelectedAdsCount = ref.watch(
      adsControllerProvider.select(
        (value) => value.currentSelectedAdIds.length,
      ),
    );

    final shownAdsCount = ref.watch(
      adsControllerProvider.select(
        (value) => value.filteredViewModels.length,
      ),
    );

    return AppTextWidget(
      '$currentSelectedAdsCount/$shownAdsCount ${context.localization.selectedAds}',
    );
  }
}