import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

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

    final email = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.email,
      ),
    );

    final isEmailValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isEmailValid,
      ),
    );

    final isEditingEmail = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isEditingEmail,
      ),
    );

    final isLoading = isEditingEmail;

    final emailChanged = userBeforeUpdate.email != email;

    final isInputValid = emailChanged && isEmailValid;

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
      disabled: !isInputValid,
      isGradient: false,
      onPressed: () {
        final controller = ref.read(
          settingsControllerProvider.notifier,
        );
        controller.editEmail(
          onSuccess: (
            String message,
          ) async {
            context.showToast(
              message,
              backgroundColor: context.theme.scaffoldBackgroundColor,
              textColor: context.theme.textTheme.bodySmall!.color,
            );
          },
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
    );
  }
}