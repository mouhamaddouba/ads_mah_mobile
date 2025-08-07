import 'package:ads_mah_mobile/app/core/utils/app_security_utils.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../global_pages/app_not_found_page.dart';
import 'app_router_routes.dart';

abstract class AppRouterUtils {
  static final _router = GoRouter(
    routes: AppRouterRoutes.routes,
    initialLocation: AppRouterEnum.root.path,
    initialExtra: null,
    debugLogDiagnostics: true,
    errorBuilder: (
      BuildContext context,
      GoRouterState state,
    ) {
      return const AppNotFoundPage();
    },
    redirect: (
      BuildContext context,
      GoRouterState state,
    ) async {
      final isRoot = state.fullPath == AppRouterEnum.root.path;
      if (isRoot) {
        final securityValues = await AppSecurityUtils.checkSecurity();

        if (securityValues.value1 || securityValues.value2) {
          return AppRouterEnum.root.path;
          // return AppRouterEnum.securityError.path;
        }
      }

      return null;
    },
    redirectLimit: 5,
  );

  static GoRouter get router => _router;
}
