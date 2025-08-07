import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import '../../providers/notification_upsert_controller_provider.dart';

class NotificationUpsertSubmitView extends HookConsumerWidget {
  const NotificationUpsertSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final title = ref.watch(
      notificationUpsertControllerProvider.select(
        (value) => value.title,
      ),
    );

    final file = ref.watch(
      notificationUpsertControllerProvider.select(
        (value) => value.file,
      ),
    );

    final notificationNameIsEmpty = title.isEmpty;
    final fileIsEmpty = file == null;

    final allConditions = notificationNameIsEmpty || fileIsEmpty;
    final buttonIsDisabled = allConditions;

    return AppButtonWidget(
      text: context.localization.save,
      disabled: buttonIsDisabled,
      isGradient: true,
      onPressed: () async {
        final state = ref.watch(
          notificationUpsertControllerProvider,
        );

        final controller = ref.watch(
          notificationUpsertControllerProvider.notifier,
        );

        // await controller.upsert(
        //   notification: state.notification.copyWith(
        //     id: '',
        //     levelId: '',
        //     title: '',
        //     file: Media.defaultObj(),
        //   ),
        //   onFailure: (
        //     String message,
        //     DialogTypeEnum dialogTypeEnum,
        //   ) async {
        //     await context.showAlertDialog(
        //       message: message,
        //       dialogTypeEnum: dialogTypeEnum,
        //     );
        //   },
        //   onSuccess: (String message) {
        //     context.showAlertDialog(
        //       message: message,
        //       dialogTypeEnum: DialogTypeEnum.success,
        //       textOk: context.localization.ok,
        //       onOk: () {
        //         context.pop();
        //         context.pop();
        //       },
        //     );
        //   },
        // );
      },
    );
  }
}
