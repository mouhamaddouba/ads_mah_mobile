import 'package:ads_mah_mobile/app/global_widgets/app_tab_bar_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/enums/user_info_details_tab_view_tab_bar_item_enum.dart';
import 'user_info_details_controller_provider.dart';

final userInfoDetailsTabViewTabBarItemsProvider =
    Provider.autoDispose.family<Map<String, AppTabBarItem>, BuildContext>(
  (
    Ref ref,
    BuildContext context,
  ) {
    final user = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.user,
      ),
    );

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    return {
      // Published ads
      UserInfoDetailsTabViewTabBarItemEnum.item01.key: AppTabBarItem(
        text: '${localizations.publishedAds} (${user.postedAds?.length ?? '...'})',
      ),

      // Ratings
      UserInfoDetailsTabViewTabBarItemEnum.item02.key: AppTabBarItem(
        text: '${localizations.ratings} (99)', // TODO: When ratings are fixed later from backend
      ),
    };
  },
  dependencies: [
    userInfoDetailsControllerProvider,
  ],
);