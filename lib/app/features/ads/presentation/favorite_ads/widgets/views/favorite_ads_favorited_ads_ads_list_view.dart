import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_widget_variation_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ads_sort_type_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/ads_view.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../domain/entities/ad.dart';
import '../../providers/favorite_ads_controller_provider.dart';

class FavoriteAdsFavoritedAdsAdsListView extends ConsumerWidget {
  const FavoriteAdsFavoritedAdsAdsListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingFavoritedAds = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.isLoadingFavoritedAds,
      ),
    );

    final favoritedAds = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.favoritedAds,
      ),
    );

    final appAssets = ref.read(
      appAssetsProvider,
    );

    // Loading circle
    if (isLoadingFavoritedAds) {
      return const AppProgressWidget();
    }

    // Its a desert here
    if (favoritedAds.isEmpty) {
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
            context.localization.youDontHaveAnyFavoritedAdsYet,
          ),
        ],
      );
    }

    return AdsView(
      isShowOnlyFavorited: true,
      widgetVariation: AdWidgetVariationEnum.vertical,
      allowedSortTypes: [
        ...AdsSortTypeEnum.values,
      ]..remove(
          AdsSortTypeEnum.popular,
        ),
      isWithSort: true,
      isWithCategoryTitleFilter: true,
      isWithGoToSearch: false,
      isWithFavorite: true,
      ads: favoritedAds,
      onAdFavoriteToggled: (
        int adId,
        bool newIsFavorited,
      ) {
        if (!newIsFavorited) {
          final unfavoritedAd = favoritedAds.firstWhere(
            (
              Ad ad,
            ) {
              return ad.id == adId;
            },
          );

          final adsController = ref.read(
            adsControllerProvider.notifier,
          );
          adsController.removeAds(
            ads: [
              unfavoritedAd,
            ],
          );

          final controller = ref.read(
            favoriteAdsControllerProvider.notifier,
          );
          controller.removeFavoritedAds(
            adIds: [
              adId,
            ],
          );
        }
      },
    );
  }
}