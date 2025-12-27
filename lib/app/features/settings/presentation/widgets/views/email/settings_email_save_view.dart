import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/settings_type_enum.dart';
import '../../../providers/settings_controller_provider.dart';

class SettingsEmailSaveView extends ConsumerWidget {
  const SettingsEmailSaveView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final userBeforeUpdate = ref.read(
      settingsControllerProvider.select(
        (value) => value.userBeforeUpdate,
      ),
    );

    final newEmail = ref.watch(
      settingsControllerProvider.select(
        (value) => value.newEmail,
      ),
    );

    final isNewEmailValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.isNewEmailValid,
      ),
    );

    final isEditingEmail = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isEditingEmail,
      ),
    );

    final isDoingOperation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isDoingOperation,
      ),
    );

    final isLoading = isEditingEmail;

    final emailChanged = userBeforeUpdate.email != newEmail;

    final isInputValid = !isLoading && emailChanged && isNewEmailValid;

    final isAllowedToEdit = isInputValid && !isDoingOperation;

    // Loading circle
    if (isLoading) {
      return const Center(
        child: AppProgressWidget(
          size: AppDimensions.circleSize44,
        ),
      );
    }

    // Save button
    return AppButtonWidget(
      text: context.localization.edit,
      disabled: !isAllowedToEdit,
      isGradient: false,
      onPressed: () {
        final controller = ref.read(
          settingsControllerProvider.notifier,
        );
        controller.editSettings(
          settingsType: SettingsTypeEnum.email,
          onSuccess: (
            String message,
          ) async {
            context.showToast(
              message,
            );
            context.pop();
          },
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
                message: message,
                dialogTypeEnum: dialogTypeEnum,
                onOk: () {
                  context.pop();
                });
          },
        );
      },
    );
  }
}