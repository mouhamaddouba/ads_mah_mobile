import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension ProfileRouting on BuildContext {
  void profileToMyAds() {
    pushNamed(
      AppRouterEnum.myAds.name,
    );
  }

  void profileToSettings() {
    pushNamed(
      AppRouterEnum.settings.name,
    );
  }

  void profileToSecurity() {
    pushNamed(
      AppRouterEnum.security.name,
    );
  }
}

extension ProfileRoutingRef on Ref {
  void profileToMyAds() {
    router.pushNamed(
      AppRouterEnum.myAds.name,
    );
  }

  void profileToSettings() {
    router.pushNamed(
      AppRouterEnum.settings.name,
    );
  }

  void profileToSecurity() {
    router.pushNamed(
      AppRouterEnum.security.name,
    );
  }
}
