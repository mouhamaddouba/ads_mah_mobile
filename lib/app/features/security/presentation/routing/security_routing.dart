import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension SecurityRouting on BuildContext {
  void securityToLogin() {
    goNamed(
      AppRouterEnum.login.name,
    );
  }
}

extension SecurityRoutingRef on Ref {
  void securityToDashboard() {
    router.replaceNamed(
      AppRouterEnum.dashboard.name,
    );
  }
}