import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/security/presentation/providers/security_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../auth/core/values/constants/auth_constants.dart';
import '../../../hooks/password_change/security_password_change_new_password_hook.dart';

class SecurityPasswordChangeNewPasswordInputView extends HookConsumerWidget {
  const SecurityPasswordChangeNewPasswordInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final newPassword = ref.watch(
      securityControllerProvider.select(
        (value) => value.newPassword,
      ),
    );

    final passwordTextEditingController = useSecurityPasswordChangeNewPassword(
      ref: ref,
      initialText: newPassword,
    );

    final isNewPasswordValid = ref.read(
      securityControllerProvider.select(
        (value) => value.isNewPasswordValid,
      ),
    );

    final isNewPasswordEmpty = passwordTextEditingController.text.isEmpty;

    final isNewPasswordShown = ref.watch(
      securityControllerProvider.select(
        (value) => value.isNewPasswordShown,
      ),
    );

    final isChangingPassword = ref.watch(
      securityControllerProvider.select(
        (value) => value.isChangingPassword,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.newPassword,
      valueWidget: AppTextFieldWidget(
        text: newPassword,
        textController: passwordTextEditingController,
        isEnabled: !isChangingPassword,
        textAlign: TextAlign.start,
        hintText: ' ',
        obscureText: !isNewPasswordShown,
        maxLines: 1,
        prefixIconData: Icons.lock,
        suffixIconData: isNewPasswordShown ? Icons.visibility : Icons.visibility_off,
        onSuffixIconTap: () {
          final controller = ref.read(
            securityControllerProvider.notifier,
          );
          controller.isFullScreenEnabledNewPasswordVisibility();
        },
        textInputAction: TextInputAction.done,
      ),
      isRequired: true,
      description: isNewPasswordEmpty
          ? null
          : isNewPasswordValid
              ? null
              : context.localization.invalidPasswordItMustContainXCharactersAtLeast(
                  AuthConstants.weakPasswordLength,
                ),
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}