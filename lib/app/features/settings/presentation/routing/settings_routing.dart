import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension SettingsRouting on BuildContext {
  void settingsToProfile() {
    goNamed(
      AppRouterEnum.profile.name,
    );
  }
}

extension SettingsRoutingRef on Ref {
  void settingsToProfile() {
    router.goNamed(
      AppRouterEnum.profile.name,
    );
  }
}