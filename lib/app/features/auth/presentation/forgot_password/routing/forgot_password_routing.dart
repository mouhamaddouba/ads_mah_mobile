import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension ForgotPasswordRoutingContext on BuildContext {
  void toResetPassword({
    required String phoneNumberOrEmail,
  }) {
    goNamed(
      AppRouterEnum.resetPassword.name,
      extra: {
        AppRouterKeys.phoneNumberOrEmail: phoneNumberOrEmail,
      },
    );
  }

  void toContactUs() {
    pushNamed(
      AppRouterEnum.contactUs.name,
    );
  }

// void forgotPasswordToLogin() {
//   goNamed(
//     AppRouterEnum.login.name,
//   );
// }
}

extension ForgotPasswordRoutingRef on Ref {
  void toResetPassword({
    required String phoneNumberOrEmail,
  }) {
    router.goNamed(
      AppRouterEnum.resetPassword.name,
      extra: {
        AppRouterKeys.phoneNumberOrEmail: phoneNumberOrEmail,
      },
    );
  }

  void toConfirmAccount({
    required String phoneNumber,
    required String email,
  }) {
    router.goNamed(
      AppRouterEnum.confirmAccount.name,
      extra: {
        AppRouterKeys.phoneNumber: phoneNumber,
        AppRouterKeys.email: email,
      },
    );
  }

  void forgotPasswordToDashboard() {
    router.replaceNamed(
      AppRouterEnum.dashboard.name,
    );
  }

// void forgotPasswordToLogin() {
//   router.goNamed(
//     AppRouterEnum.login.name,
//   );
// }
}