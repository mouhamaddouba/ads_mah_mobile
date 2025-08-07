import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'general_operations_sheet_content.dart';
import 'providers/general_operations_sheet_controller_provider.dart';

class GeneralOperationSheetView extends ConsumerWidget {
  final bool withCut;
  final bool withCopy;
  final bool withPaste;
  final bool withDelete;
  final bool withEdit;
  final bool withAdd;
  final bool withShowContent;
  final void Function()? onCut;
  final void Function()? onCopy;
  final void Function()? onPaste;
  final void Function()? onDelete;
  final void Function()? onEdit;
  final void Function()? onAdd;
  final void Function()? onShowContent;

  const GeneralOperationSheetView({
    super.key,
    this.withCut = false,
    this.withCopy = false,
    this.withPaste = false,
    this.withDelete = false,
    this.withEdit = false,
    this.withAdd = false,
    this.withShowContent = false,
    this.onCut,
    this.onCopy,
    this.onPaste,
    this.onDelete,
    this.onEdit,
    this.onAdd,
    this.onShowContent,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          generalOperationSheetControllerProvider.notifier,
        );

        controller.afterViewReady(
          withCut: withCut,
          withCopy: withCopy,
          withPaste: withPaste,
          withDelete: withDelete,
          withEdit: withEdit,
          withAdd: withAdd,
          withShowContent: withShowContent,
        );
      },
    );

    return AppBottomSheetTemplateWidget(
      content: GeneralOperationSheetContent(
        onCut: onCut,
        onCopy: onCopy,
        onPaste: onPaste,
        onDelete: onDelete,
        onEdit: onEdit,
        onAdd: onAdd,
        onShowContent: onShowContent,
      ),
      // header: GeneralOperationsHeaderView(),
    );
  }
}
