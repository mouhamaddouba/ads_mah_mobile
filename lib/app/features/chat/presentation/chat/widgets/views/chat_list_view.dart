import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_refresh_indicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/chat_controller_provider.dart';
import '../chat_item_widget.dart';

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
        ) => value.chats,
      ),
    );

    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        final controller = ref.read(
          chatControllerProvider.notifier,
        );
        await controller.refreshChats(
          onFailure:
              (
                String message,
                DialogTypeEnum dialogTypeEnum,
              ) async {
                await context.showAlertDialog(
                  message: message,
                  dialogTypeEnum: dialogTypeEnum,
                  onOk: () {
                    context.pop();
                  },
                );
              },
        );
      },
      child: ListView.separated(
        itemCount: chats.length,
        padding: const EdgeInsets.symmetric(
          vertical: AppDimensions.marginOrPadding16,
        ),
        separatorBuilder:
            (
              BuildContext context,
              int index,
            ) => const Gap(
              AppDimensions.marginOrPadding12,
            ),
        itemBuilder:
            (
              BuildContext context,
              int index,
            ) {
              // Chat item
              final chat = chats[index];

              return ChatItemWidget(
                chat: chat,
              );
            },
      ),
    );
  }
}
