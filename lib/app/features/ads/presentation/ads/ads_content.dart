import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_favorite_changes_tracking_provider.dart';
import 'providers/ad_widget_index_provider.dart';
import 'providers/ad_widget_is_with_boosts_tags_provider.dart';
import 'providers/ad_widget_is_with_favorite_provider.dart';
import 'providers/ad_widget_variation_provider.dart';
import 'widgets/ad/ad_widget.dart';
import 'widgets/views/ads_sort_input_view.dart';

class AdsContent extends ConsumerWidget {
  const AdsContent({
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

    final viewModels = ref.watch(
      adsControllerProvider.select(
        (value) => value.filteredViewModels,
      ),
    );

    final isShowOnlyFavorited = ref.watch(
      adsControllerProvider.select(
        (value) => value.isShowOnlyFavorited,
      ),
    );

    final adsFavoriteChangesTracking = ref.watch(
      adsFavoriteChangesTrackingProvider,
    );

    final widgetVariation = ref.watch(
      adsControllerProvider.select(
        (value) => value.widgetVariation,
      ),
    );

    final isWithSort = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithSort,
      ),
    );

    final isWithFavorite = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithFavorite,
      ),
    );

    final isWithBoostsTags = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithBoostsTags,
      ),
    );

    final isWithGoToSearch = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithGoToSearch,
      ),
    );

    final title = ref.watch(
      adsControllerProvider.select(
        (value) => value.title,
      ),
    );

    // if (isLoadingAdViewModels) {
    //   return const Center(
    //     child: AppProgressWidget(),
    //   );
    // }

    final adsList = List.generate(
      viewModels.length,
      (
        int index,
      ) {
        if (isShowOnlyFavorited) {
          final ad = viewModels[index].data;
          final adFavoriteChange = adsFavoriteChangesTracking[ad.id ?? -1];

          final isAdFavoriteChangeNull = adFavoriteChange == null;
          final isAdFavoritedNull = ad.isFavorited == null;

          if (!isAdFavoriteChangeNull && adFavoriteChange == false) {
            return const SizedBox.shrink();
          }
          if (!isAdFavoritedNull && ad.isFavorited == false) {
            return const SizedBox.shrink();
          }
        }

        return ProviderScope(
          overrides: [
            adWidgetIndexProvider.overrideWithValue(
              index,
            ),
            adWidgetVariationProvider.overrideWithValue(
              widgetVariation,
            ),
            adWidgetIsWithFavoriteProvider.overrideWithValue(
              isWithFavorite,
            ),
            adWidgetIsWithBoostsTagsProvider.overrideWithValue(
              isWithBoostsTags,
            ),
          ],
          child: const AdWidget().addMargin(
            start: widgetVariation.isVertical
                ? AppDimensions.zero
                : index == 0
                    ? AppDimensions.zero
                    : AppDimensions.marginOrPadding10,
            top: !widgetVariation.isVertical
                ? AppDimensions.zero
                : index == 0
                    ? AppDimensions.zero
                    : AppDimensions.marginOrPadding10,
          ),
        );
      },
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            // Title
            if (title.isNotNullOrEmpty)
              Expanded(
                child: AppSkeletonizerWidget(
                  isLoading: isLoadingAdViewModels,
                  child: AppTextWidget(
                    title,
                    fontSize: AppDimensions.fontSize24,
                  ),
                ),
              ),

            // Spacer
            const Spacer(),

            // Go to search button
            if (isWithGoToSearch)
              AppIconButtonWidget(
                iconData: Icons.arrow_forward,
                iconSize: AppDimensions.iconSize30,
                width: AppDimensions.width30,
                height: AppDimensions.height30,
                color: context.theme.colorScheme.onSurface,
                isCircular: true,
                onTap: () {
                  // TODO: Go to search page
                },
              ).addMargin(
                start: AppDimensions.marginOrPadding24,
              ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Sort
        if (isWithSort)
          Row(
            children: [
              // Title
              AppTextWidget(
                context.localization.sortBy,
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Input
              const Expanded(
                child: AdsSortInputView(),
              ),
            ],
          ),

        // Ads list
        widgetVariation.isVertical
            ? Column(
                children: [
                  ...adsList,
                ],
              )
            : SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: adsList,
                ),
              ),

        // SizedBox(
        //   height: 500,
        //   child: ListView.builder(
        //     itemCount: 10,
        //     itemExtent: 200,
        //     cacheExtent: 200,
        //     scrollDirection: Axis.horizontal,
        //     itemBuilder: (
        //       BuildContext context,
        //       int index,
        //     ) {
        //       return ProviderScope(
        //         overrides: [
        //           adWidgetIndexProvider.overrideWithValue(
        //             index,
        //           ),
        //         ],
        //         child: const AdWidget(),
        //       );
        //     },
        //   ),
        // ),
      ],
    );
  }
}