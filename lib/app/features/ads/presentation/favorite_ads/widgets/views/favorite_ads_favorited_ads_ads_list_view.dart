import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_widget_variation_enum.dart';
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

    // TODO: Fix later
    // final adsFavoriteChangesTracking = ref.listen(
    //   adsFavoriteChangesTrackingProvider,
    //   (
    //     Map<int, bool>? previous,
    //     Map<int, bool>? next,
    //   ) async {
    //     if (next == null || next.isEmpty) {
    //       return;
    //     }
    //
    //     if (previous == null || previous.isEmpty) {
    //       return;
    //     }
    //
    //     final nextReduced = next
    //       ..removeWhere(
    //         (
    //           int adId,
    //           bool isFavorited,
    //         ) {
    //           if (previous.containsKey(
    //                 adId,
    //               ) &&
    //               previous[adId] == isFavorited) {
    //             return true;
    //           }
    //
    //           return false;
    //         },
    //       );
    //
    //     if (nextReduced.isEmpty) {
    //       return;
    //     }
    //
    //     final controller = ref.read(
    //       favoriteAdsControllerProvider.notifier,
    //     );
    //     controller.updateIsLoadingFavoritedAds(
    //       isLoadingFavoritedAds: true,
    //     );
    //     await controller.getFavoritedAds(
    //       onSuccess: (
    //         String message,
    //       ) async {},
    //       onFailure: (
    //         String message,
    //         DialogTypeEnum dialogTypeEnum,
    //       ) async {
    //         // TODO: Retry behavior cant use pop here (If there's another stacked ui it will pop it)
    //
    //         // await context.showAlertDialog(
    //         //   message: message,
    //         //   dialogTypeEnum: dialogTypeEnum,
    //         //   onOk: () {
    //         //     context.pop();
    //         //   },
    //         // );
    //       },
    //     );
    //
    //     final adsController = ref.read(
    //       adsControllerProvider.notifier,
    //     );
    //     adsController.updateIsLoadingAdViewModels(
    //       isLoadingAdViewModels: true,
    //     );
    //     adsController.updateAds(
    //       ads: favoritedAds,
    //     );
    //   },
    // );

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
            ads: [
              unfavoritedAd,
            ],
          );
        }
      },
    );
  }
}