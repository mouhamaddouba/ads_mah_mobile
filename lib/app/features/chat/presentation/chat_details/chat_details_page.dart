import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'chat_details_content.dart';
import 'providers/chat_details_controller_provider.dart';
import 'widgets/views/chat_details_app_bar_view.dart';

/// Chat details page displaying messages in a conversation.
class ChatDetailsPage extends ConsumerStatefulWidget {
  final Chat chat;

  const ChatDetailsPage({
    super.key,
    required this.chat,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChatDetailsPageState();
}

class _ChatDetailsPageState extends ConsumerState<ChatDetailsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        if (!mounted) return;
        final controller = ref.read(
          chatDetailsControllerProvider.notifier,
        );
        final authService = ref.read(
          authServiceProvider,
        );
        final authToken = await authService.token;

        await controller.afterViewReady(
          chat: widget.chat,
          authToken: authToken,
          onChatDeleted: () {
            if (context.mounted) {
              context.pop();
            }
          },
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            if (!context.mounted) return;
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
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBasePage(
      appBar: ChatDetailsAppBarView(
        chatId: widget.chat.id,
      ),
      content: ChatDetailsContent(
        chatId: widget.chat.id,
      ),
      withHorizontalPadding: false,
      withAppBarHorizontalPadding: true,
      withAppBarVerticalPadding: false,
      backgroundColor: context.backgroundForSplashAndAuthPages,
      statusBarColor: context.backgroundForSplashAndAuthPages,
    );
  }
}
