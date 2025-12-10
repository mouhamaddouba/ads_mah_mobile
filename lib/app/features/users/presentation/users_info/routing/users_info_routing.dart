import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension UsersInfoRouting on BuildContext {
  Future<Map<int, bool>?> usersInfoToUserDetails({
    required int userId,
  }) async {
    final result = await pushNamed<Map<int, bool>>(
      AppRouterEnum.userDetails.name,
      pathParameters: {
        AppRouterKeys.userId: userId.toString(),
      },
    );

    return result;
  }
}

extension UsersInfoRoutingRef on Ref {
  void usersInfoToLogin() {
    router.goNamed(
      AppRouterEnum.login.name,
    );
  }

  Future<Map<int, bool>?> usersInfoToUserDetails({
    required int userId,
  }) async {
    final result = await router.pushNamed<Map<int, bool>>(
      AppRouterEnum.userDetails.name,
      pathParameters: {
        AppRouterKeys.userId: userId.toString(),
      },
    );

    return result;
  }
}