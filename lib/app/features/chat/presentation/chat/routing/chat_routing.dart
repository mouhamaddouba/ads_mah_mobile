import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Routing extensions for chat list navigation.
extension ChatRoutingContext on BuildContext {
  /// Navigate to chat details page.
  Future<void> chatToChatDetails({
    required Chat chat,
  }) {
    return pushNamed(
      AppRouterEnum.chatDetails.name,
      extra: {
        AppRouterKeys.chat: chat,
      },
    );
  }
}
