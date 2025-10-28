import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../hooks/forgot_password_password_confirm_hook.dart';
import '../../../providers/forgot_password_controller_provider.dart';

class ForgotPasswordStep05PasswordConfirmView extends HookConsumerWidget {
  const ForgotPasswordStep05PasswordConfirmView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final passwordConfirm = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.passwordConfirm,
      ),
    );

    final password = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.password,
      ),
    );

    final passwordConfirmTextEditingController = useForgotPasswordPasswordConfirm(
      ref: ref,
      initialText: passwordConfirm,
    );

    final isPasswordRepeatedCorrectly = ref.read(
      forgotPasswordControllerProvider.select(
        (value) => value.isPasswordRepeatedCorrectly,
      ),
    );

    final isPasswordConfirmEmpty = passwordConfirmTextEditingController.text.isEmpty;

    final isPasswordConfirmShown = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.isPasswordConfirmShown,
      ),
    );

    final isResettingPassword = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.isResettingPassword,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.confirmPassword,
      valueWidget: AppTextFieldWidget(
        text: passwordConfirm,
        textController: passwordConfirmTextEditingController,
        isEnabled: !isResettingPassword,
        textAlign: TextAlign.start,
        hintText: ' ',
        obscureText: !isPasswordConfirmShown,
        maxLines: 1,
        prefixIconData: Icons.lock,
        suffixIconData: isPasswordConfirmShown ? Icons.visibility : Icons.visibility_off,
        onSuffixIconTap: () {
          final controller = ref.read(
            forgotPasswordControllerProvider.notifier,
          );
          controller.isFullScreenEnabledPasswordConfirmVisibility();
        },
        textInputAction: TextInputAction.done,
      ),
      isRequired: true,
      description: isPasswordConfirmEmpty
          ? null
          : isPasswordRepeatedCorrectly
              ? null
              : context.localization.passwordDoesntMatch,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}
