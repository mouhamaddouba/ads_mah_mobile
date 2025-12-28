import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/settings_controller_provider.dart';

class SettingsDeleteAccountSaveView extends ConsumerWidget {
  const SettingsDeleteAccountSaveView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isDeletingUser = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isDeletingUser,
      ),
    );

    final isDoingOperation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isDoingOperation,
      ),
    );

    final isLoading = isDeletingUser;

    final isAllowedToEdit = !isDoingOperation;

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
      text: context.localization.deleteMyAccount,
      color: AppColors.black01,
      disabled: !isAllowedToEdit,
      isGradient: false,
      onPressed: () async {
        await context.showAlertDialog(
          message: context.localization.areYouSureYouWantToDeleteAccount,
          dialogTypeEnum: DialogTypeEnum.danger,
          onOk: () {
            context.pop();

            final controller = ref.read(
              settingsControllerProvider.notifier,
            );
            controller.deleteUser(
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
                  dialogTypeEnum: DialogTypeEnum.error,
                  onOk: () {
                    context.pop();
                  },
                );
              },
            );
          },
          onCancel: () {
            context.pop();
          },
        );
      },
    );
  }
}