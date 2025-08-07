import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension KnowledgeBasesRouting on BuildContext {
  void toAppVideoPlayer({
    required String path,
  }) {
    pushNamed(
      AppRouterEnum.videoPlayer.name,
      extra: {
        AppRouterKeys.path: path,
      },
    );
  }
}
