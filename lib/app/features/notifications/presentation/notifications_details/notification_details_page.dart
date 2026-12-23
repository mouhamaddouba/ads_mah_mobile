import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'notification_details_content.dart';
import 'providers/notification_details_controller_provider.dart';
import 'widgets/views/notification_details_app_bar_view.dart';

class NotificationDetailsPage extends ConsumerStatefulWidget {
  final String id;

  const NotificationDetailsPage({
    super.key,
    required this.id,
  });

  @override
  ConsumerState<NotificationDetailsPage> createState() => _NotificationDetailsPageState();
}

class _NotificationDetailsPageState extends ConsumerState<NotificationDetailsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          notificationDetailsControllerProvider.notifier,
        );

        controller.afterViewReady(
          id: widget.id,
        );

        controller.get(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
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
    return const AppBasePage(
      appBar: NotificationDetailsAppBarView(),
      content: NotificationDetailsContent(),
    );
  }
}
