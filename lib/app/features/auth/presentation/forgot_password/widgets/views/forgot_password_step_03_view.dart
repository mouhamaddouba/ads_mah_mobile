import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/forgot_password_new_password_confirm_hook.dart';
import '../../hooks/forgot_password_new_password_hook.dart';
import '../../providers/forgot_password_controller_provider.dart';

class ForgotPasswordStep03View extends HookConsumerWidget {
  const ForgotPasswordStep03View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final newPasswordTextEditingController = useForgotPasswordNewPassword(
      ref: ref,
    );

    final newPasswordConfirmTextEditingController = useForgotPasswordNewPasswordConfirm(
      ref: ref,
    );

    final isNewPasswordValid = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.isNewPasswordValid,
      ),
    );

    final isNewPasswordEmpty = ref
        .watch(
          forgotPasswordControllerProvider.select(
            (value) => value.newPassword,
          ),
        )
        .isEmpty;

    final isNewPasswordRepeatedCorrectly = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.isNewPasswordRepeatedCorrectly,
      ),
    );

    final isNewPasswordConfirmEmpty = ref
        .watch(
          forgotPasswordControllerProvider.select(
            (value) => value.newPasswordConfirm,
          ),
        )
        .isEmpty;

    final newPasswordStrength = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.newPasswordStrength,
      ),
    );

    final isResettingPassword = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.isResettingPassword,
      ),
    );

    final isLoading = isResettingPassword;

    final canResetPassword = !isNewPasswordRepeatedCorrectly || !isNewPasswordValid;

    final String newPasswordStrengthVerbal;
    final Color newPasswordStrengthColor;

    if (newPasswordStrength == 1) {
      newPasswordStrengthVerbal = context.localization.weak;
      newPasswordStrengthColor = AppColors.red02;
    } else if (newPasswordStrength == 2) {
      newPasswordStrengthVerbal = context.localization.medium;
      newPasswordStrengthColor = AppColors.yellow01;
    } else if (newPasswordStrength == 3) {
      newPasswordStrengthVerbal = context.localization.strong;
      newPasswordStrengthColor = AppColors.green02;
    } else {
      newPasswordStrengthVerbal = context.localization.invalidData;
      newPasswordStrengthColor = context.theme.textTheme.bodyMedium!.color!;
    }

    return Column(
      children: [
        // New password
        AppLabelValueWidget(
          label: context.localization.newPassword,
          valueWidget: Consumer(
            builder: (
              BuildContext context,
              WidgetRef ref,
              Widget? child,
            ) {
              final newPassword = ref.watch(
                forgotPasswordControllerProvider.select(
                  (value) => value.newPassword,
                ),
              );

              final isNewPasswordShown = ref.watch(
                forgotPasswordControllerProvider.select(
                  (value) => value.isNewPasswordShown,
                ),
              );

              return AppTextFieldWidget(
                // textColor: isNewPasswordValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
                textAlign: TextAlign.start,
                textController: newPasswordTextEditingController,
                text: newPassword,
                hintText: ' ',
                obscureText: !isNewPasswordShown,
                maxLines: 1,
                prefixIconData: Icons.lock,
                suffixIconData: isNewPasswordShown ? Icons.visibility : Icons.visibility_off,
                onSuffixIconTap: () {
                  ref
                      .read(
                        forgotPasswordControllerProvider.notifier,
                      )
                      .isFullScreenEnabledNewPasswordVisibility();
                },
                textInputAction: TextInputAction.done,
              );
            },
          ),
          isRequired: true,
          description: isNewPasswordEmpty
              ? null
              : !isNewPasswordValid
                  ? context.localization.invalidPasswordMustBe8CharactersAtLeast
                  : null,
          descriptionColor: context.theme.colorScheme.error,
        ),

        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // New password confirm
        AppLabelValueWidget(
          label: context.localization.confirmPassword,
          valueWidget: Consumer(
            builder: (
              BuildContext context,
              WidgetRef ref,
              Widget? child,
            ) {
              final newPasswordConfirm = ref.watch(
                forgotPasswordControllerProvider.select(
                  (value) => value.newPasswordConfirm,
                ),
              );

              final isNewPasswordConfirmShown = ref.watch(
                forgotPasswordControllerProvider.select(
                  (value) => value.isNewPasswordConfirmShown,
                ),
              );

              return AppTextFieldWidget(
                // textColor: isNewPasswordRepeatedCorrectly ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
                textAlign: TextAlign.start,
                textController: newPasswordConfirmTextEditingController,
                text: newPasswordConfirm,
                hintText: ' ',
                obscureText: !isNewPasswordConfirmShown,
                maxLines: 1,
                prefixIconData: Icons.lock,
                suffixIconData: isNewPasswordConfirmShown ? Icons.visibility : Icons.visibility_off,
                onSuffixIconTap: () {
                  ref
                      .read(
                        forgotPasswordControllerProvider.notifier,
                      )
                      .isFullScreenEnabledNewPasswordConfirmVisibility();
                },
                textInputAction: TextInputAction.done,
              );
            },
          ),
          isRequired: true,
          description: isNewPasswordConfirmEmpty
              ? null
              : !isNewPasswordRepeatedCorrectly
                  ? context.localization.passwordDoesntMatch
                  : null,
          descriptionColor: context.theme.colorScheme.error,
        ),

        if (isNewPasswordRepeatedCorrectly && isNewPasswordValid)
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

        // NewPassword strength
        if (isNewPasswordRepeatedCorrectly && isNewPasswordValid)
          AppTextWidget(
            '${context.localization.passwordStrength} ',
            textAlign: TextAlign.center,
            fontSize: AppDimensions.fontSize14,
            fontWeight: FontWeight.w600,
            textColor: context.theme.textTheme.bodySmall!.color,
            children: [
              // NewPassword strength level
              AppTextWidget(
                newPasswordStrengthVerbal,
                textAlign: TextAlign.center,
                fontSize: AppDimensions.fontSize14,
                fontWeight: FontWeight.w800,
                textColor: newPasswordStrengthColor,
              ),
            ],
          ),

        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Loading circle
        if (isLoading)
          Center(
            child: const AppProgressWidget(
              size: AppDimensions.circleSize44,
            ),
          ),

        // Step navigation
        if (!isLoading)
          Row(
            spacing: AppDimensions.marginOrPadding10,
            children: [
              // Back
              Expanded(
                flex: 1,
                child: AppButtonWidget(
                  text: context.localization.back,
                  textColor: context.theme.colorScheme.onSurface,
                  color: context.theme.colorScheme.surface,
                  isGradient: false,
                  onPressed: () {
                    final controller = ref.read(
                      forgotPasswordControllerProvider.notifier,
                    );

                    controller.step03Back();
                  },
                ),
              ),

              // Reset password
              Expanded(
                flex: 2,
                child: AppButtonWidget(
                  text: context.localization.reset,
                  isGradient: false,
                  disabled: canResetPassword,
                  onPressed: () {
                    final controller = ref.read(
                      forgotPasswordControllerProvider.notifier,
                    );

                    controller.step03Next();
                  },
                ),
              ),
            ],
          ),
      ],
    );
  }
}