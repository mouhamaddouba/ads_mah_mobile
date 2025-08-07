import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension AppSettingsRouting on BuildContext {
  void appSettingsToLogin() {
    goNamed(
      AppRouterEnum.login.name,
    );
  }

  void appSettingsToProfile() {
    pushNamed(
      AppRouterEnum.profile.name,
    );
  }

  void appSettingsToNotifications() {
    pushNamed(
      AppRouterEnum.notifications.name,
    );
  }

  void appSettingsToFavorites() {
    pushNamed(
      AppRouterEnum.favorites.name,
    );
  }
}
