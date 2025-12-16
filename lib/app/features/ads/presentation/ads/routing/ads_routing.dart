import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension AdsRouting on BuildContext {
  void adsToAdDetails({
    required int adId,
  }) {
    pushNamed(
      AppRouterEnum.adDetails.name,
      pathParameters: {
        AppRouterKeys.adId: adId.toString(),
      },
    );
  }

  void adsToAdsSearch({
    required int categoryId,
  }) {
    pushNamed(
      AppRouterEnum.adsSearch.name,
      extra: {
        AppRouterKeys.categoryId: categoryId,
      },
    );
  }
}

extension AdsRoutingRef on Ref {
  void adsToLogin() {
    router.goNamed(
      AppRouterEnum.login.name,
    );
  }

  void adsToAdDetails({
    required int adId,
  }) {
    router.pushNamed(
      AppRouterEnum.adDetails.name,
      pathParameters: {
        AppRouterKeys.adId: adId.toString(),
      },
    );
  }

  void adsToAdsSearch({
    required int categoryId,
  }) {
    router.pushNamed(
      AppRouterEnum.adsSearch.name,
      extra: {
        AppRouterKeys.categoryId: categoryId,
      },
    );
  }
}