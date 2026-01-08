import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/chat_controller_provider.dart';
import 'widgets/views/chat_empty_view.dart';
import 'widgets/views/chat_list_view.dart';

/// Content widget for the chat list screen.
class ChatContent extends ConsumerWidget {
  const ChatContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      chatControllerProvider.select(
        (
          value,
        ) =>
            value.isLoading,
      ),
    );

    final hasChats = ref.watch(
      chatControllerProvider.select(
        (
          value,
        ) =>
            value.hasChats,
      ),
    );

    // Loading state
    if (isLoading) {
      return const Center(
        child: AppProgressWidget(),
      );
    }

    // Empty state
    if (!hasChats) {
      return const ChatEmptyView();
    }

    // Chat list
    return Padding(
      padding: EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: const ChatListView(),
    );
  }
}
