import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_refresh_indicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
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
            await context.showAlertDialog<void>(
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
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        padding: const EdgeInsets.only(
          top: AppDimensions.marginOrPadding04,
          bottom: AppDimensions.marginOrPadding32,
        ),
        itemBuilder: (
          BuildContext context,
          int index,
        ) {
          // Chat item
          final chat = chats[index];

          return AppSettleIn(
            key: ValueKey('settle-${chat.id}'),
            index: index,
            offsetY: 22,
            child: ChatWidget(
              chat: chat,
            ),
          );
        },
        separatorBuilder: (
          BuildContext context,
          int index,
        ) =>
            Padding(
          padding: const EdgeInsetsDirectional.only(
            start: 78,
            end: 12,
          ),
          child: Divider(
            height: 1,
            thickness: 0.6,
            color: context.theme.colorScheme.onSurface.withValues(alpha: 0.07),
          ),
        ),
      ),
    );
  }
}
