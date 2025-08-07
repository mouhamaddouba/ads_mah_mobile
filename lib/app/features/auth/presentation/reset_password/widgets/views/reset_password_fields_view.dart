import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/reset_password/hooks/reset_password_confirm_password_hook.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/reset_password/hooks/reset_password_new_password_hook.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/reset_password_controller_provider.dart';

class ResetPasswordFieldsView extends HookConsumerWidget {
  const ResetPasswordFieldsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final newPasswordTextEditingController = useResetPasswordNewPassword(
      ref: ref,
    );

    final confirmPasswordTextEditingController = useResetPasswordConfirmPassword(
      ref: ref,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // New password
        AppLabelValueWidget(
          label: context.localization.newPassword,
          valueWidget: Consumer(
            builder: (
              BuildContext context,
              WidgetRef widgetRef,
              Widget? widget,
            ) {
              final newPassword = widgetRef.watch(
                resetPasswordControllerProvider.select(
                  (value) => value.newPassword,
                ),
              );

              final isNewPasswordShown = widgetRef.watch(
                resetPasswordControllerProvider.select(
                  (value) => value.isNewPasswordShown,
                ),
              );

              return AppTextFieldWidget(
                textController: newPasswordTextEditingController,
                text: newPassword,
                hintText: ' ',
                obscureText: !isNewPasswordShown,
                maxLines: 1,
                textAlign: TextAlign.start,
                suffixIconData: isNewPasswordShown ? Icons.visibility : Icons.visibility_off,
                onSuffixIconTap: () {
                  widgetRef
                      .read(
                        resetPasswordControllerProvider.notifier,
                      )
                      .isFullScreenEnabledNewPasswordVisibility();
                },
              );
            },
          ),
          isRequired: true,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Confirm password
        AppLabelValueWidget(
          label: context.localization.confirmPassword,
          valueWidget: Consumer(
            builder: (
              BuildContext context,
              WidgetRef widgetRef,
              Widget? widget,
            ) {
              final confirmPassword = widgetRef.watch(
                resetPasswordControllerProvider.select(
                  (value) => value.confirmPassword,
                ),
              );

              final isConfirmPasswordShown = widgetRef.watch(
                resetPasswordControllerProvider.select(
                  (value) => value.isConfirmPasswordShown,
                ),
              );

              return AppTextFieldWidget(
                textController: confirmPasswordTextEditingController,
                text: confirmPassword,
                hintText: ' ',
                obscureText: !isConfirmPasswordShown,
                maxLines: 1,
                textAlign: TextAlign.start,
                suffixIconData: isConfirmPasswordShown ? Icons.visibility : Icons.visibility_off,
                onSuffixIconTap: () {
                  widgetRef
                      .read(
                        resetPasswordControllerProvider.notifier,
                      )
                      .isFullScreenEnabledConfirmPasswordVisibility();
                },
                textInputAction: TextInputAction.done,
              );
            },
          ),
          isRequired: true,
        ),
      ],
    );
  }
}
