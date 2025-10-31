import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/security/presentation/hooks/password_change/security_password_change_current_password_hook.dart';
import 'package:ads_mah_mobile/app/features/security/presentation/providers/security_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../auth/core/values/constants/auth_constants.dart';

class SecurityPasswordChangeCurrentPasswordInputView extends HookConsumerWidget {
  const SecurityPasswordChangeCurrentPasswordInputView({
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

    final passwordTextEditingController = useSecurityPasswordChangeCurrentPassword(
      ref: ref,
      initialText: currentPassword,
    );

    final isCurrentPasswordValid = ref.read(
      securityControllerProvider.select(
        (value) => value.isCurrentPasswordValid,
      ),
    );

    final isCurrentPasswordEmpty = passwordTextEditingController.text.isEmpty;

    final isCurrentPasswordShown = ref.watch(
      securityControllerProvider.select(
        (value) => value.isCurrentPasswordShown,
      ),
    );

    final isChangingPassword = ref.watch(
      securityControllerProvider.select(
        (value) => value.isChangingPassword,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.currentPassword,
      valueWidget: AppTextFieldWidget(
        text: currentPassword,
        textController: passwordTextEditingController,
        isEnabled: !isChangingPassword,
        textAlign: TextAlign.start,
        hintText: ' ',
        obscureText: !isCurrentPasswordShown,
        maxLines: 1,
        prefixIconData: Icons.lock,
        suffixIconData: isCurrentPasswordShown ? Icons.visibility : Icons.visibility_off,
        onSuffixIconTap: () {
          final controller = ref.read(
            securityControllerProvider.notifier,
          );
          controller.isFullScreenEnabledCurrentPasswordVisibility();
        },
        textInputAction: TextInputAction.done,
      ),
      isRequired: true,
      description: isCurrentPasswordEmpty
          ? null
          : isCurrentPasswordValid
              ? null
              : context.localization.invalidPasswordItMustContainXCharactersAtLeast(
                  AuthConstants.weakPasswordLength,
                ),
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}