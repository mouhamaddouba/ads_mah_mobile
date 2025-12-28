import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_widget_variation_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ads_sort_type_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/ads_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/my_ads_controller_provider.dart';

class MyAdsActiveAdsListView extends ConsumerWidget {
  const MyAdsActiveAdsListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingAds = ref.watch(
      myAdsControllerProvider.select(
        (value) => value.isLoadingAds,
      ),
    );

    final ads = ref.watch(
      myAdsControllerProvider.select(
        (value) => value.ads,
      ),
    );

    final appAssets = ref.read(
      appAssetsProvider,
    );

    // Loading circle
    if (isLoadingAds) {
      return const AppProgressWidget();
    }

    // Its a desert here
    if (ads.isNullOrEmpty) {
      return Column(
        children: [
          // Image
          AppImageWidget(
            path: appAssets.noDataDesert,
            width: double.infinity,
            height: AppDimensions.height200,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Its a desert here tip
          AppTextWidget(
            context.localization.itsADesertHere,
            fontSize: AppDimensions.fontSize20,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Description tip
          AppTextWidget(
            context.localization.youDontHaveAnyActiveAdsYet,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Publish ad
          IntrinsicWidth(
            child: AppButtonWidget(
              text: context.localization.publishAnAd,
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: AppDimensions.marginOrPadding10,
              ),
              isGradient: false,
              icon: AppIconWidget(
                iconData: Icons.add_box_outlined,
                color: context.theme.colorScheme.onPrimary,
              ),
              onPressed: () {
                final controller = ref.read(
                  myAdsControllerProvider.notifier,
                );
                controller.toPublishAd();
              },
            ),
          ),
        ],
      );
    }

    return AdsView(
      widgetVariation: AdWidgetVariationEnum.manage,
      allowedSortTypes: [...AdsSortTypeEnum.values]..removeWhere(
          (
            AdsSortTypeEnum sortType,
          ) {
            return sortType == AdsSortTypeEnum.popular ||
                sortType == AdsSortTypeEnum.saveLatest ||
                sortType == AdsSortTypeEnum.saveOldest;
          },
        ),
      isWithSort: true,
      isWithAdTitleSearch: true,
      isWithCategoryTitleFilter: true,
      isWithGoToSearch: false,
      isWithFavorite: true,
      ads: ads,
      // onAdFavoriteToggled: (
      //   int adId,
      //   bool newIsFavorited,
      // ) {
      //   if (!newIsFavorited) {
      //     final unfavoritedAd = ads.firstWhere(
      //       (
      //         Ad ad,
      //       ) {
      //         return ad.id == adId;
      //       },
      //     );
      //
      //     final adsController = ref.read(
      //       adsControllerProvider.notifier,
      //     );
      //     adsController.removeAds(
      //       ads: [
      //         unfavoritedAd,
      //       ],
      //     );
      //
      //     final controller = ref.read(
      //       myAdsControllerProvider.notifier,
      //     );
      //     controller.removeFavoritedAds(
      //       ads: [
      //         unfavoritedAd,
      //       ],
      //     );
      //   }
      // },
    );
  }
}