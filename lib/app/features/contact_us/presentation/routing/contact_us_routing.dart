import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension ContactUsRouting on BuildContext {
  void toLogin() {
    goNamed(
      AppRouterEnum.login.name,
    );
  }
}
