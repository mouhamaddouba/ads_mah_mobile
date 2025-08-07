import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension NotificationsRouting on BuildContext {
  void notificationsToNotificationDetails({
    required String id,
  }) {
    pushNamed(
      AppRouterEnum.notificationDetails.name,
      extra: {
        AppRouterKeys.notificationId: id,
      },
    );
  }

  void notificationsToNotificationUpsert({
    required String id,
  }) {
    pushNamed(
      AppRouterEnum.notificationUpsert.name,
      extra: {
        AppRouterKeys.notificationId: id,
      },
    );
  }
}
