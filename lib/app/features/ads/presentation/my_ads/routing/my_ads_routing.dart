import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension MyAdsRouting on BuildContext {
  // void settingsToProfile() {
  //   goNamed(
  //     AppRouterEnum.profile.name,
  //   );
  // }
}

extension MyAdsRoutingRef on Ref {
  Future<Object?> myAdsToPublishAd() {
    return router.pushNamed(
      AppRouterEnum.publishAd.name,
    );
  }
}
