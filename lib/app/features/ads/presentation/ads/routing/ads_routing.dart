import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension PublishAdRouting on BuildContext {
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
}

extension PublishAdRoutingRef on Ref {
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
}