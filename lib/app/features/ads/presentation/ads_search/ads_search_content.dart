import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads_search/providers/ads_search_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'hooks/ads_search_scroll_controller_hook.dart';
import 'widgets/views/ads_search_ads_list_view.dart';

class AdsSearchContent extends HookConsumerWidget {
  const AdsSearchContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingFilteredAds = ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.isLoadingFilteredAds,
      ),
    );

    // final isLoadingFilteredAdsNextChunk = ref.watch(
    //   adsSearchControllerProvider.select(
    //     (value) => value.isLoadingFilteredAdsNextChunk,
    //   ),
    // );

    final adsTotalCount = ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.adsTotalCount,
      ),
    );

    final currentFetchedAdsCount = ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.currentFetchedAdsCount,
      ),
    );

    final scrollController = useAdsSearchScrollController(
      ref: ref,
    );

    return AppContainerWidget(
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: ListView(
        controller: scrollController,
        children: [
          // Ads list
          const AdsSearchAdsListView(),

          // Space
          const Gap(AppDimensions.marginOrPadding24),

          AppContainerWidget(
            padding: EdgeInsetsDirectional.zero,
            borderRadius: AppDimensions.zero,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Loading circle
                // if (isLoadingFilteredAdsNextChunk)
                if (isLoadingFilteredAds)
                  const AppProgressWidget(
                    size: AppDimensions.circleSize20,
                  ),

                // Ads current and total count
                if (adsTotalCount != -1)
                  AppTextWidget(
                    '$currentFetchedAdsCount / $adsTotalCount',
                    textDirection: TextDirection.ltr,
                  ).addMargin(
                    start: AppDimensions.marginOrPadding10,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}