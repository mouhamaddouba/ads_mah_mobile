import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'notifications_content.dart';
import 'providers/notifications_controller_provider.dart';
import 'widgets/views/notifications_app_bar_view.dart';

class NotificationsPage extends ConsumerStatefulWidget {
  const NotificationsPage({
    super.key,
  });

  @override
  ConsumerState<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends ConsumerState<NotificationsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          notificationsControllerProvider.notifier,
        );
        controller.getAll(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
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
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBasePage(
      appBar: const NotificationsAppBarView(),
      content: const NotificationsContent(),
      backgroundColor: context.theme.colorScheme.surface,
      withHorizontalPadding: false,
    );
  }
}