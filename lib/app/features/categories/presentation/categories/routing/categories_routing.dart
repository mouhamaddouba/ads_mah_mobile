import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension CategoriesRouting on BuildContext {
  void categoriesToAdsSearch({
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

extension CategoriesRoutingRef on Ref {
  void categoriesToAdsSearch({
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