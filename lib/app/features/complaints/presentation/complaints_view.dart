import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/values/enums/complaint_target_type_enum.dart';
import 'complaints_content.dart';
import 'providers/complaints_controller_provider.dart';

class ComplaintsView extends ConsumerStatefulWidget {
  final ComplaintTargetTypeEnum target;
  final int? adIdValue;
  final int? complaintAboutUserIdValue;

  const ComplaintsView({
    super.key,
    required this.target,
    this.adIdValue,
    this.complaintAboutUserIdValue,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ComplaintsViewState();
}

class _ComplaintsViewState extends ConsumerState<ComplaintsView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          complaintsControllerProvider.notifier,
        );
        await controller.afterViewReady(
          target: widget.target,
          adIdValue: widget.adIdValue,
          complaintAboutUserIdValue: widget.complaintAboutUserIdValue,
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                context.pop();
                context.pop();
              },
            );
          },
          onSuccess: (
            String message,
          ) async {},
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return ComplaintsContent();
  }
}