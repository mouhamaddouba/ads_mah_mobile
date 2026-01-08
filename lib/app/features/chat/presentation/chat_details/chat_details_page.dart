import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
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
  final int chatId;

  const ChatDetailsPage({
    super.key,
    required this.chatId,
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
        final authService = ref.read(
          authServiceProvider,
        );
        final user = await authService.user;

        if (user == null) return;

        final controller = ref.read(
          chatDetailsControllerProvider.notifier,
        );

        await controller.afterViewReady(
          chatId: widget.chatId,
          currentUserId: user.id,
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
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBasePage(
      appBar: ChatDetailsAppBarView(
        chatId: widget.chatId,
      ),
      content: ChatDetailsContent(
        chatId: widget.chatId,
      ),
      withHorizontalPadding: false,
      backgroundColor: context.backgroundForSplashAndAuthPages,
      statusBarColor: context.backgroundForSplashAndAuthPages,
    );
  }
}
