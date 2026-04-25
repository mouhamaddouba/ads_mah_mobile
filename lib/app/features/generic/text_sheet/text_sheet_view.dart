import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/text_sheet_controller_provider.dart';
import 'text_sheet_content.dart';
import 'widgets/view/text_sheet_header_view.dart';

class TextSheetView extends ConsumerStatefulWidget {
  final String? title;
  final String? initialText;
  final bool? isEnabled;

  const TextSheetView({
    super.key,
    required this.title,
    this.initialText,
    this.isEnabled = true,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TextSheetViewState();
}

class _TextSheetViewState extends ConsumerState<TextSheetView> {
  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBottomSheetTemplateWidget(
      header: TextSheetHeaderView(),
      content: const TextSheetContent(),
    );
  }

  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          textSheetControllerProvider.notifier,
        );
        controller.afterViewReady(
          title: widget.title,
          text: widget.initialText ?? '',
          isEnabled: widget.isEnabled,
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
}
