import 'package:ads_mah_mobile/app/global_widgets/app_tab_bar_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/enums/favorite_ads/favorite_ads_tab_view_tab_bar_item_enum.dart';

final favoriteAdsTabViewTabBarItemsProvider =
    Provider.autoDispose.family<Map<String, AppTabBarItem>, BuildContext>(
  (
    Ref ref,
    BuildContext context,
  ) {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    return {
      // Favorited ads
      FavoriteAdsTabViewTabBarItemEnum.item01.key: AppTabBarItem(
        text: localizations.savedAds,
      ),

      // Followed users ads
      FavoriteAdsTabViewTabBarItemEnum.item02.key: AppTabBarItem(
        text: localizations.followedUsersAds,
      ),
    };
  },
);