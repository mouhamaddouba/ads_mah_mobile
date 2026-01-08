import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/chat_controller_provider.dart';
import 'chat_item_widget.dart';

/// Displays the list of chats.
class ChatListView extends ConsumerWidget {
  const ChatListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final chats = ref.watch(
      chatControllerProvider.select(
        (
          value,
        ) =>
            value.chats,
      ),
    );

    return ListView.separated(
      itemCount: chats.length,
      separatorBuilder: (
        context,
        index,
      ) =>
          const Divider(
        height: 1,
      ),
      itemBuilder: (
        context,
        index,
      ) {
        final chat = chats[index];
        return ChatItemWidget(
          chat: chat,
        );
      },
    );
  }
}
