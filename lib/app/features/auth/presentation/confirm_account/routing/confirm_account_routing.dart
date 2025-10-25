import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension ConfirmAccountRoutingContext on BuildContext {
  void toContactUs() {
    pushNamed(
      AppRouterEnum.contactUs.name,
    );
  }

  void toLogin({
    required String phoneNumber,
    required String email,
    required String password,
  }) {
    goNamed(
      AppRouterEnum.login.name,
      extra: {
        AppRouterKeys.phoneNumber: phoneNumber,
        AppRouterKeys.email: email,
        AppRouterKeys.password: password,
      },
    );
  }

  void confirmAccountToRegister({
    required String email,
  }) {
    goNamed(
      AppRouterEnum.register.name,
      extra: {
        AppRouterKeys.email: email,
      },
    );
  }
}

extension ConfirmAccountRef on Ref {
  void toContactUs() {
    router.pushNamed(
      AppRouterEnum.contactUs.name,
    );
  }

  void toLogin() {
    router.goNamed(
      AppRouterEnum.login.name,
    );
  }

  void confirmAccountToRegister({
    required String email,
  }) {
    router.goNamed(
      AppRouterEnum.register.name,
      extra: {
        AppRouterKeys.email: email,
      },
    );
  }
}