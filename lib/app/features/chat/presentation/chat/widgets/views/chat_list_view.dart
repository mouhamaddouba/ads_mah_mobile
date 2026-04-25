import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_refresh_indicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/chat_controller_provider.dart';
import '../chat_widget.dart';

/// Displays the list of chats.
class ChatListView extends ConsumerStatefulWidget {
  const ChatListView({
    super.key,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChatListViewState();
}

class _ChatListViewState extends ConsumerState<ChatListView> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      ref.read(chatControllerProvider.notifier).fetchChats(
            onFailure: (
              _,
              __,
            ) async {},
            isLoadMore: true,
          );
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final chats = ref.watch(
      chatControllerProvider.select(
        (
          value,
        ) =>
            value.chats,
      ),
    );

    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        final controller = ref.read(
          chatControllerProvider.notifier,
        );
        await controller.fetchChats(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            if (!mounted) return;
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
          },
        );
      },
      child: ListView.separated(
        controller: _scrollController,
        itemCount: chats.length,
        padding: const EdgeInsets.symmetric(
          vertical: AppDimensions.zero,
        ),
        itemBuilder: (
          BuildContext context,
          int index,
        ) {
          // Chat item
          final chat = chats[index];

          return ChatWidget(
            chat: chat,
          );
        },
        separatorBuilder: (
          BuildContext context,
          int index,
        ) =>
            const Gap(
          AppDimensions.marginOrPadding12,
        ),
      ),
    );
  }
}
