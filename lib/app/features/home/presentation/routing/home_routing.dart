import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension HomeRouting on BuildContext {
  void homeToLogin() {
    goNamed(
      AppRouterEnum.login.name,
    );
  }

  Future<dynamic> homeToProducts({
    required List<Category> categories,
    required Category category,
    required bool? withAppBar,
    required bool? isFavorite,
  }) {
    return pushNamed(
      AppRouterEnum.products.name,
      extra: {
        AppRouterKeys.categories: categories,
        AppRouterKeys.category: category,
        AppRouterKeys.withAppBar: withAppBar,
        AppRouterKeys.isFavorite: isFavorite,
      },
    );
  }

  void homeToFavorites() {
    pushNamed(
      AppRouterEnum.favorites.name,
    );
  }

  void homeToPublishAd() {
    pushNamed(
      AppRouterEnum.publishAd.name,
    );
  }
}