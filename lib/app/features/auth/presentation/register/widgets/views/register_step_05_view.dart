import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/info/app_phone_number_info_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localization_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../hooks/register_password_confirm_hook.dart';
import '../../hooks/register_password_hook.dart';
import '../../hooks/register_username_hook.dart';
import '../../providers/register_controller_provider.dart';

class RegisterStep05View extends HookConsumerWidget {
  const RegisterStep05View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final passwordTextEditingController = useRegisterPassword(
      ref: ref,
    );

    final passwordConfirmTextEditingController = useRegisterPasswordConfirm(
      ref: ref,
    );

    final isPasswordValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.isPasswordValid,
      ),
    );

    final isPasswordEmpty = ref
        .watch(
          registerControllerProvider.select(
            (value) => value.password,
          ),
        )
        .isEmpty;

    final isPasswordRepeatedCorrectly = ref.watch(
      registerControllerProvider.select(
        (value) => value.isPasswordRepeatedCorrectly,
      ),
    );

    final isPasswordConfirmEmpty = ref
        .watch(
          registerControllerProvider.select(
            (value) => value.passwordConfirm,
          ),
        )
        .isEmpty;

    final passwordStrength = ref.watch(
      registerControllerProvider.select(
        (value) => value.passwordStrength,
      ),
    );

    final isRegistering = ref.watch(
      registerControllerProvider.select(
        (value) => value.isRegistering,
      ),
    );

    final isLoading = isRegistering;

    final canRegister = !isPasswordRepeatedCorrectly || !isPasswordValid;

    final String passwordStrengthVerbal;
    final Color passwordStrengthColor;

    if (passwordStrength == 1) {
      passwordStrengthVerbal = context.localization.weak;
      passwordStrengthColor = AppColors.red02;
    } else if (passwordStrength == 2) {
      passwordStrengthVerbal = context.localization.medium;
      passwordStrengthColor = AppColors.yellow01;
    } else if (passwordStrength == 3) {
      passwordStrengthVerbal = context.localization.strong;
      passwordStrengthColor = AppColors.green02;
    } else {
      passwordStrengthVerbal = context.localization.invalidData;
      passwordStrengthColor = context.theme.textTheme.bodyMedium!.color!;
    }

    return Column(
      children: [
        // Password
        AppLabelValueWidget(
          label: context.localization.password,
          valueWidget: Consumer(
            builder: (
              BuildContext context,
              WidgetRef ref,
              Widget? child,
            ) {
              final password = ref.watch(
                registerControllerProvider.select(
                  (value) => value.password,
                ),
              );

              final isPasswordShown = ref.watch(
                registerControllerProvider.select(
                  (value) => value.isPasswordShown,
                ),
              );

              return AppTextFieldWidget(
                // textColor: isPasswordValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
                textAlign: TextAlign.start,
                textController: passwordTextEditingController,
                text: password,
                hintText: ' ',
                obscureText: !isPasswordShown,
                maxLines: 1,
                prefixIconData: Icons.lock,
                suffixIconData: isPasswordShown ? Icons.visibility : Icons.visibility_off,
                onSuffixIconTap: () {
                  ref
                      .read(
                        registerControllerProvider.notifier,
                      )
                      .isFullScreenEnabledPasswordVisibility();
                },
                textInputAction: TextInputAction.done,
              );
            },
          ),
          isRequired: true,
          description: isPasswordEmpty
              ? null
              : !isPasswordValid
                  ? context.localization.invalidPasswordMustBe8CharactersAtLeast
                  : null,
          descriptionColor: context.theme.colorScheme.error,
        ),

        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Password confirm
        AppLabelValueWidget(
          label: context.localization.confirmPassword,
          valueWidget: Consumer(
            builder: (
              BuildContext context,
              WidgetRef ref,
              Widget? child,
            ) {
              final passwordConfirm = ref.watch(
                registerControllerProvider.select(
                  (value) => value.passwordConfirm,
                ),
              );

              final isPasswordConfirmShown = ref.watch(
                registerControllerProvider.select(
                  (value) => value.isPasswordConfirmShown,
                ),
              );

              return AppTextFieldWidget(
                // textColor: isPasswordRepeatedCorrectly ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
                textAlign: TextAlign.start,
                textController: passwordConfirmTextEditingController,
                text: passwordConfirm,
                hintText: ' ',
                obscureText: !isPasswordConfirmShown,
                maxLines: 1,
                prefixIconData: Icons.lock,
                suffixIconData: isPasswordConfirmShown ? Icons.visibility : Icons.visibility_off,
                onSuffixIconTap: () {
                  ref
                      .read(
                        registerControllerProvider.notifier,
                      )
                      .isFullScreenEnabledPasswordConfirmVisibility();
                },
                textInputAction: TextInputAction.done,
              );
            },
          ),
          isRequired: true,
          description: isPasswordConfirmEmpty
              ? null
              : !isPasswordRepeatedCorrectly
                  ? context.localization.passwordDoesntMatch
                  : null,
          descriptionColor: context.theme.colorScheme.error,
        ),

        if (isPasswordRepeatedCorrectly && isPasswordValid)
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

        // Password strength
        if (isPasswordRepeatedCorrectly && isPasswordValid)
          AppTextWidget(
            '${context.localization.passwordStrength} ',
            textAlign: TextAlign.center,
            fontSize: AppDimensions.fontSize14,
            fontWeight: FontWeight.w600,
            textColor: context.theme.textTheme.bodySmall!.color,
            children: [
              // Password strength level
              AppTextWidget(
                passwordStrengthVerbal,
                textAlign: TextAlign.center,
                fontSize: AppDimensions.fontSize14,
                fontWeight: FontWeight.w800,
                textColor: passwordStrengthColor,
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
                      registerControllerProvider.notifier,
                    );

                    controller.step05Back();
                  },
                ),
              ),

              // Register
              Expanded(
                flex: 2,
                child: AppButtonWidget(
                  text: context.localization.register,
                  isGradient: false,
                  disabled: canRegister,
                  onPressed: () {
                    final controller = ref.read(
                      registerControllerProvider.notifier,
                    );

                    controller.step05Next();
                  },
                ),
              ),
            ],
          ),
      ],
    );
  }
}