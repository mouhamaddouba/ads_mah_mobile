import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'chat_content.dart';
import 'providers/chat_controller_provider.dart';
import 'widgets/views/chat_app_bar_view.dart';

/// Chat list page displaying all conversations.
class ChatPage extends ConsumerStatefulWidget {
  const ChatPage({
    super.key,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChatPageState();
}

class _ChatPageState extends ConsumerState<ChatPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final authService = ref.read(
          authServiceProvider,
        );
        final user = await authService.user;
        final token = await authService.token;

        if (user == null || token.isEmpty) {
          return;
        }

        final controller = ref.read(
          chatControllerProvider.notifier,
        );

        await controller.afterViewReady(
          currentUserId: user.id,
          authToken: token,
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
      appBar: const ChatAppBarView(),
      content: const ChatContent(),
      withHorizontalPadding: false,
      backgroundColor: context.backgroundForSplashAndAuthPages,
      statusBarColor: context.backgroundForSplashAndAuthPages,
    );
  }
}
