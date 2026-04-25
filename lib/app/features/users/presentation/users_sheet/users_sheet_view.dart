import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/users_sheet_controller_provider.dart';
import 'users_sheet_content.dart';
import 'widgets/view/users_sheet_header_view.dart';

class UsersSheetView extends ConsumerStatefulWidget {
  final String? title;
  final String? roles;
  final String? departmentsCodes;

  const UsersSheetView({
    super.key,
    this.title,
    this.roles,
    this.departmentsCodes,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _FiltersSheetViewState();
}

class _FiltersSheetViewState extends ConsumerState<UsersSheetView> {
  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBottomSheetTemplateWidget(
      header: UsersSheetHeaderView(
        title: widget.title,
      ),
      content: const UsersSheetContent(),
    );
  }

  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          usersSheetControllerProvider.notifier,
        );

        controller.afterViewReady(
          roles: widget.roles,
          departmentsCodes: widget.departmentsCodes,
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
