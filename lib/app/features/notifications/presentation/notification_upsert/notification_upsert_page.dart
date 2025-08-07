import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';

import 'notification_upsert_content.dart';
import 'providers/notification_upsert_controller_provider.dart';
import 'widgets/views/notification_upsert_app_bar_view.dart';

class NotificationUpsertPage extends ConsumerStatefulWidget {
  final String? id;

  const NotificationUpsertPage({
    super.key,
    required this.id,
  });

  @override
  ConsumerState<NotificationUpsertPage> createState() => _NotificationUpsertPageState();
}

class _NotificationUpsertPageState extends ConsumerState<NotificationUpsertPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          notificationUpsertControllerProvider.notifier,
        );

        controller.afterViewReady(
          id: widget.id,
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return const AppBasePage(
      appBar: NotificationUpsertAppBarView(),
      content: NotificationUpsertContent(),
    );
  }
}
