import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_widget_variation_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ads_sort_type_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/ads_view.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/user_info_details/providers/user_info_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class UserInfoDetailsPublishedAdsAdsListView extends ConsumerWidget {
  const UserInfoDetailsPublishedAdsAdsListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final publishedAds = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.user.postedAds,
      ),
    );

    final isLoadingUser = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.isLoadingUser,
      ),
    );

    if (isLoadingUser) {
      return const AppProgressWidget();
    }

    return AdsView(
      widgetVariation: AdWidgetVariationEnum.vertical,
      allowedSortTypes: [
        ...AdsSortTypeEnum.values,
      ]..removeWhere(
          (
            AdsSortTypeEnum sortType,
          ) {
            return sortType == AdsSortTypeEnum.popular ||
                sortType == AdsSortTypeEnum.saveLatest ||
                sortType == AdsSortTypeEnum.saveOldest ||
                sortType == AdsSortTypeEnum.oldest ||
                sortType == AdsSortTypeEnum.priceDescending;
          },
        ),
      isWithSort: true,
      isWithAdTitleSearch: true,
      // isWithFilter: true, // TODO: Implement after backend fixes it
      isWithGoToSearch: false,
      isWithFavorite: true,
      ads: publishedAds ?? [],
    );
  }
}
