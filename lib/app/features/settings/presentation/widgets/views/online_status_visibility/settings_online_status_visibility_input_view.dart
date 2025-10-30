import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_switch_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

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

    return Row(
      children: [
        // Switch
        AppSwitchWidget(
          isEnabled: !isEditingOnlineStatusVisibility,
          initialValue: isOnlineVisible,
          text: context.localization.onlineStatusVisibility,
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

            controller.editOnlineStatusVisibility(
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