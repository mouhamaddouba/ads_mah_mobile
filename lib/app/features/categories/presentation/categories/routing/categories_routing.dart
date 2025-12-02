import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension CategoriesRouting on BuildContext {
  void toAdsSearch() {
    pushNamed(
      AppRouterEnum.adsSearch.name,
    );
  }
}

extension CategoriesRoutingRef on Ref {
  void toAdsSearch() {
    router.pushNamed(
      AppRouterEnum.adsSearch.name,
    );
  }
}