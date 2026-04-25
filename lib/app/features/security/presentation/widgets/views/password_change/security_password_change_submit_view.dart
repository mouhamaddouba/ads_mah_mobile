import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/security_controller_provider.dart';
import 'security_password_change_two_factor_authentication_view.dart';

class SecurityPasswordChangeSubmitView extends ConsumerWidget {
  const SecurityPasswordChangeSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final currentPassword = ref.watch(
      securityControllerProvider.select(
        (value) => value.currentPassword,
      ),
    );

    final newPassword = ref.watch(
      securityControllerProvider.select(
        (value) => value.newPassword,
      ),
    );

    final isCurrentPasswordValid = ref.read(
      securityControllerProvider.select(
        (value) => value.isCurrentPasswordValid,
      ),
    );

    final isNewPasswordValid = ref.read(
      securityControllerProvider.select(
        (value) => value.isNewPasswordValid,
      ),
    );

    final isChangingPassword = ref.watch(
      securityControllerProvider.select(
        (value) => value.isChangingPassword,
      ),
    );

    final isDoingOperation = ref.watch(
      securityControllerProvider.select(
        (value) => value.isDoingOperation,
      ),
    );

    final newPasswordChangedFromCurrent = newPassword != currentPassword;

    final isInputValid = newPasswordChangedFromCurrent && isCurrentPasswordValid && isNewPasswordValid;

    final isAllowedToSubmit = isInputValid && !isDoingOperation;

    // Loading circle
    if (isChangingPassword) {
      return const Center(
        child: AppProgressWidget(
          size: AppDimensions.circleSize44,
        ),
      );
    }

    // Submit button
    return AppButtonWidget(
      text: context.localization.changePassword,
      disabled: !isAllowedToSubmit,
      isGradient: false,
      onPressed: () async {
        final controller = ref.read(
          securityControllerProvider.notifier,
        );
        await controller.changePassword(
          onSuccess: (
            bool isTwoFactorAuthenticationRequired,
            String message,
          ) async {
            context.pop();

            if (isTwoFactorAuthenticationRequired) {
              await context.showAlertDialog(
                dialogTypeEnum: DialogTypeEnum.neutral,
                content: SecurityPasswordChangeTwoFactorAuthenticationView(),
                onClose: () async {
                  // log out forcefully
                },
              );
            }
            if (!isTwoFactorAuthenticationRequired) {
              context.showToast(
                message,
              );
            }
          },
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