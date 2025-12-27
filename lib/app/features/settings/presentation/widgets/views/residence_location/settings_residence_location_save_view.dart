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

class SettingsResidenceLocationSaveView extends ConsumerWidget {
  const SettingsResidenceLocationSaveView({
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

    final residenceLocation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.residenceLocation,
      ),
    );

    final isResidenceLocationValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isResidenceLocationValid,
      ),
    );

    final isEditingResidenceLocation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isEditingResidenceLocation,
      ),
    );

    final isDoingOperation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isDoingOperation,
      ),
    );

    final isLoading = isEditingResidenceLocation;

    final residenceLocationChanged = userBeforeUpdate.residenceLocation != residenceLocation;

    final isInputValid = residenceLocationChanged && isResidenceLocationValid;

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
          settingsType: SettingsTypeEnum.residenceLocation,
          onSuccess: (
            String message,
          ) async {
            context.showToast(
              message,
            );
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