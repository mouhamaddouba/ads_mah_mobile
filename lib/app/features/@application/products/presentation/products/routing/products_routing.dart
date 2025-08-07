import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension ProductsRouting on BuildContext {
  void productsToProductDetails({
    required String id,
  }) {
    pushNamed(
      AppRouterEnum.productDetails.name,
      extra: {
        AppRouterKeys.productId: id,
      },
    );
  }
}
