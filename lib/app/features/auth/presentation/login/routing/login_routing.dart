import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension LoginRoutingContext on BuildContext {
  void toDashboard() {
    goNamed(
      AppRouterEnum.dashboard.name,
    );
  }

  void toRegister() {
    goNamed(
      AppRouterEnum.register.name,
    );
  }

  void toForgotPassword() {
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
  void toDashboard() {
    router.goNamed(
      AppRouterEnum.dashboard.name,
    );
  }

  void toRegister() {
    router.goNamed(
      AppRouterEnum.register.name,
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
