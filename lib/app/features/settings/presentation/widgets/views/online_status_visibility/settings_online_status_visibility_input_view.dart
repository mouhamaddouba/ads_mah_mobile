import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_switch_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/settings_type_enum.dart';
import '../../../providers/settings_controller_provider.dart';

class SettingsOnlineStatusVisibilityInputView extends ConsumerWidget {
  const SettingsOnlineStatusVisibilityInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isOnlineVisible = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.isOnlineVisible,
      ),
    );

    final isEditingOnlineStatusVisibility = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isEditingOnlineStatusVisibility,
      ),
    );

    final isDoingOperation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isDoingOperation,
      ),
    );

    final isAllowedToEdit = !isDoingOperation;

    return Row(
      children: [
        // Switch
        AppSwitchWidget(
          isEnabled: isAllowedToEdit,
          initialValue: isOnlineVisible,
          text: context.localization.online,
          onChanged: (
            bool value,
          ) {
            final controller = ref.read(
              settingsControllerProvider.notifier,
            );
            final user = ref
                .read(
                  settingsControllerProvider,
                )
                .user;
            controller.updateUser(
              user: user.copyWith(
                isOnlineVisible: value,
              ),
            );

            controller.editSettings(
              settingsType: SettingsTypeEnum.onlineStatusVisibility,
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
                // Revert switch visually back to original
                final userBeforeUpdate = ref
                    .read(
                      settingsControllerProvider,
                    )
                    .userBeforeUpdate;
                controller.updateUser(
                  user: user.copyWith(
                    isOnlineVisible: userBeforeUpdate.isOnlineVisible,
                  ),
                );

                await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                    onOk: () {
                      context.pop();
                    });
              },
            );
          },
        ),

        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Loading circle
        if (isEditingOnlineStatusVisibility)
          const Center(
            child: AppProgressWidget(
              size: AppDimensions.circleSize20,
            ),
          ),
      ],
    );
  }
}