import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'favorite_ads_favorited_ads_ads_list_view.dart';
import 'favorite_ads_favorited_ads_filter_view.dart';
import 'favorite_ads_favorited_ads_sort_input_view.dart';

class FavoriteAdsFavoritedAdsView extends StatelessWidget {
  const FavoriteAdsFavoritedAdsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // You can see all your favorited tip
        AppTextWidget(
          context.localization.youCanSeeAllYourFavoritedClassifiedAdsAcrossAllConnectedDevices,
          fontSize: AppDimensions.fontSize22,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // If an ad is no longer active tip
        AppTextWidget(
          context.localization.ifAnAdIsNoLongerActiveItWillAutomaticallyDisappearFromYourFavorites,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Sort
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
              child: FavoriteAdsFavoritedAdsSortInputView(),
            ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Filter
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            AppTextWidget(
              context.localization.filterBy,
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Input
            const Expanded(
              child: FavoriteAdsFavoritedAdsFilterView(),
            ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Ads list
        const FavoriteAdsFavoritedAdsAdsListView(),
      ],
    );
  }
}