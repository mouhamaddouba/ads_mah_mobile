import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension RegisterRoutingContext on BuildContext {
  void registerToLogin() {
    goNamed(
      AppRouterEnum.login.name,
    );
  }

  void toContactUs() {
    pushNamed(
      AppRouterEnum.contactUs.name,
    );
  }

  void toDashboard() {
    pushNamed(
      AppRouterEnum.dashboard.name,
    );
  }
}

extension RegisterRoutingRef on Ref {
  // void toLogin({
  //   required String phoneNumber,
  //   required String email,
  //   required String password,
  // }) {
  //   router.goNamed(
  //     AppRouterEnum.login.name,
  //     extra: {
  //       AppRouterKeys.phoneNumber: phoneNumber,
  //       AppRouterKeys.email: email,
  //       AppRouterKeys.password: password,
  //     },
  //   );
  // }

  void registerToLogin() {
    router.goNamed(
      AppRouterEnum.login.name,
    );
  }

  void registerToDashboard() {
    router.replaceNamed(
      AppRouterEnum.dashboard.name,
    );
  }

  void toConfirmAccount({
    required String phoneNumber,
    required String email,
    required String password,
  }) {
    router.goNamed(
      AppRouterEnum.confirmAccount.name,
      extra: {
        AppRouterKeys.phoneNumber: phoneNumber,
        AppRouterKeys.email: email,
        AppRouterKeys.password: password,
      },
    );
  }
}