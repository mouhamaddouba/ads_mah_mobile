import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension AdsRouting on BuildContext {
  Future<Map<int, bool>?> adsToAdDetails({
    required int adId,
  }) async {
    final result = await pushNamed<Map<int, bool>>(
      AppRouterEnum.adDetails.name,
      pathParameters: {
        AppRouterKeys.adId: adId.toString(),
      },
    );

    return result;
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

  Future<Map<int, bool>?> adsToAdDetails({
    required int adId,
  }) async {
    final result = await router.pushNamed<Map<int, bool>>(
      AppRouterEnum.adDetails.name,
      pathParameters: {
        AppRouterKeys.adId: adId.toString(),
      },
    );

    return result;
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