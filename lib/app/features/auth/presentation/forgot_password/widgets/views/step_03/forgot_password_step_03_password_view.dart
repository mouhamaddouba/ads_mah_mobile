import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_field_widget.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/constants/auth_constants.dart';
import '../../../hooks/forgot_password_password_hook.dart';
import '../../../providers/forgot_password_controller_provider.dart';

class ForgotPasswordStep05PasswordView extends HookConsumerWidget {
  const ForgotPasswordStep05PasswordView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final password = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.password,
      ),
    );

    final passwordTextEditingController = useForgotPasswordPassword(
      ref: ref,
      initialText: password,
    );

    final isPasswordValid = ref.read(
      forgotPasswordControllerProvider.select(
        (value) => value.isPasswordValid,
      ),
    );

    final isPasswordEmpty = passwordTextEditingController.text.isEmpty;

    final isPasswordShown = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.isPasswordShown,
      ),
    );

    final isResettingPassword = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.isResettingPassword,
      ),
    );

    return AuthFieldWidget(
      label: context.localization.password,
      isRequired: true,
      description: isPasswordEmpty
          ? null
          : isPasswordValid
              ? null
              : context.localization.invalidPasswordItMustContainXCharactersAtLeast(
                  AuthConstants.weakPasswordLength,
                ),
      descriptionColor: context.theme.colorScheme.error,
      text: password,
      textController: passwordTextEditingController,
      isEnabled: !isResettingPassword,
      textAlign: TextAlign.start,
      hintText: ' ',
      obscureText: !isPasswordShown,
      maxLines: 1,
      prefixIconData: Icons.lock_outline_rounded,
      suffixIconData: isPasswordShown ? Icons.visibility : Icons.visibility_off,
      onSuffixIconTap: () {
        final controller = ref.read(
          forgotPasswordControllerProvider.notifier,
        );
        controller.isFullScreenEnabledPasswordVisibility();
      },
      textInputAction: TextInputAction.done,
    );
  }
}
