import 'package:ads_mah_mobile/app/global_widgets/app_error_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/enums/user_info_details_tab_view_tab_bar_item_enum.dart';
import '../widgets/views/user_info_details_published_ads_view.dart';
import '../widgets/views/ratings/user_info_details_ratings_view.dart';
import 'user_info_details_controller_provider.dart';

final userInfoDetailsTabViewSelectedViewProvider = Provider.autoDispose<Widget>(
  (
    Ref ref,
  ) {
    final userInfoDetailsTabViewViews = <String, Widget>{
      // Published ads
      UserInfoDetailsTabViewTabBarItemEnum.item01.key: const UserInfoDetailsPublishedAdsView(),

      // Ratings
      UserInfoDetailsTabViewTabBarItemEnum.item02.key: const UserInfoDetailsRatingsView(),
    };

    final tabViewSelectedTabKey = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.tabViewSelectedTabKey,
      ),
    );

    return userInfoDetailsTabViewViews[tabViewSelectedTabKey] ??
        AppErrorWidget(
          message: 'Selected tab error',
        );
  },
  dependencies: [
    userInfoDetailsControllerProvider,
  ],
);