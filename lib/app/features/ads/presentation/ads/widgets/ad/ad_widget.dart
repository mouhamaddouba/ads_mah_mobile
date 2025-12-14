import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_widget_variation_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_widget_variation_provider.dart';
import '../../providers/ads_controller_provider.dart';
import 'horizontal_ad_widget.dart';
import 'manage_ad_widget.dart';
import 'vertical_ad_widget.dart';

class AdWidget extends ConsumerWidget {
  const AdWidget({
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

    final widgetVariation = ref.watch(
      adWidgetVariationProvider,
    );

    return AppSkeletonizerWidget(
      isLoading: isLoadingAdViewModels,
      child: switch (widgetVariation) {
        AdWidgetVariationEnum.horizontal => const HorizontalAdWidget(),
        AdWidgetVariationEnum.vertical => const VerticalAdWidget(),
        AdWidgetVariationEnum.manage => const ManageAdWidget(),
      },
    );
  }
}