import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_widget_variation_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/ads_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_search_controller_provider.dart';

class AdsSearchAdsListView extends ConsumerWidget {
  const AdsSearchAdsListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingCategories = ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.isLoadingCategories,
      ),
    );

    final appAssets = ref.read(
      appAssetsProvider,
    );

    // Loading circle
    if (false) {
      return const AppProgressWidget();
    }

    return AdsView(
      widgetVariation: AdWidgetVariationEnum.vertical,
      isWithGoToSearch: false,
      isWithFilter: true,
      ads: [],
    );
  }
}