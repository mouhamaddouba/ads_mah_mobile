import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension PublishAdRouting on BuildContext {
  // void settingsToProfile() {
  //   goNamed(
  //     AppRouterEnum.profile.name,
  //   );
  // }
}

extension PublishAdRoutingRef on Ref {
  void publishAdToMyAds() {
    router.pushReplacementNamed(
      AppRouterEnum.myAds.name,
    );
  }
}