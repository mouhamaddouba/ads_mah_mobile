import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension UsersInfoRouting on BuildContext {
  void usersInfoToUserDetails({
    required int userId,
  }) {
    pushNamed(
      AppRouterEnum.userDetails.name,
      pathParameters: {
        AppRouterKeys.userId: userId.toString(),
      },
    );
  }
}

extension UsersInfoRoutingRef on Ref {
  void usersInfoToLogin() {
    router.pushNamed(
      AppRouterEnum.login.name,
    );
  }

  void usersInfoToUserDetails({
    required int userId,
  }) {
    router.pushNamed(
      AppRouterEnum.userDetails.name,
      pathParameters: {
        AppRouterKeys.userId: userId.toString(),
      },
    );
  }
}