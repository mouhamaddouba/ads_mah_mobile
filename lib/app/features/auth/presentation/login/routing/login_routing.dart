import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension LoginRoutingContext on BuildContext {
  void loginToDashboard() {
    replaceNamed(
      AppRouterEnum.dashboard.name,
    );
  }

  void loginToRegister() {
    pushNamed(
      AppRouterEnum.register.name,
    );
  }

  void toConfirmAccount({
    required String purpose,
    required String email,
  }) {
    goNamed(
      AppRouterEnum.confirmAccount.name,
      extra: {
        AppRouterKeys.purpose: purpose,
        AppRouterKeys.email: email,
      },
    );
  }

  void loginToForgotPassword() {
    pushNamed(
      AppRouterEnum.forgotPassword.name,
    );
  }

  void toContactUs() {
    pushNamed(
      AppRouterEnum.contactUs.name,
    );
  }
}

extension LoginRoutingRef on Ref {
  void loginToDashboard() {
    router.replaceNamed(
      AppRouterEnum.dashboard.name,
    );
  }

  void loginToRegister() {
    router.pushNamed(
      AppRouterEnum.register.name,
    );
  }

  void toConfirmAccount({
    required String purpose,
    required String email,
  }) {
    router.goNamed(
      AppRouterEnum.confirmAccount.name,
      extra: {
        AppRouterKeys.purpose: purpose,
        AppRouterKeys.email: email,
      },
    );
  }
}