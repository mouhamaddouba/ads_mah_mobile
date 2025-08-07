import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension ResetPasswordRoutingContext on BuildContext {
  void toContactUs() {
    pushNamed(
      AppRouterEnum.contactUs.name,
    );
  }

  void toLogin() {
    goNamed(
      AppRouterEnum.login.name,
    );
  }
}

extension ResetPasswordRoutingRef on Ref {
  void toLogin() {
    router.goNamed(
      AppRouterEnum.login.name,
    );
  }
}
