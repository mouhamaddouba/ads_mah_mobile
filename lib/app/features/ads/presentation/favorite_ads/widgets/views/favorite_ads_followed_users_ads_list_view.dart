import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_widget_variation_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/ads_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/favorite_ads_controller_provider.dart';

class FavoriteAdsFollowedUsersAdsListView extends ConsumerWidget {
  const FavoriteAdsFollowedUsersAdsListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    final isLoadingFollowedUsers = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.isLoadingFollowedUsers,
      ),
    );

    // TODO: Needs syncing with tracking just like favorited ads
    // final usersInfoFollowChangesTracking = ref.watch(
    //   usersInfoFollowChangesTrackingProvider,
    // );

    final followedUsersAds = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.followedUsersAds,
      ),
    );

    // Loading
    if (isLoadingFollowedUsers) {
      return const AppProgressWidget();
    }

    // Its a desert here
    if (followedUsersAds.isEmpty) {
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
            context.localization.youDontHaveAnyFollowedUsersYet,
          ),
        ],
      );
    }

    return AdsView(
      widgetVariation: AdWidgetVariationEnum.vertical,
      isWithGoToSearch: false,
      isWithFavorite: true,
      ads: followedUsersAds,
    );
  }
}