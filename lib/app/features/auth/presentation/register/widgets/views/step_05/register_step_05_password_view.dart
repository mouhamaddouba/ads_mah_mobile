import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_field_widget.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/constants/auth_constants.dart';
import '../../../hooks/register_password_hook.dart';
import '../../../providers/register_controller_provider.dart';

class RegisterStep05PasswordView extends HookConsumerWidget {
  const RegisterStep05PasswordView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final password = ref.watch(
      registerControllerProvider.select(
        (value) => value.password,
      ),
    );

    final passwordTextEditingController = useRegisterPassword(
      ref: ref,
      initialText: password,
    );

    final isPasswordValid = ref.read(
      registerControllerProvider.select(
        (value) => value.isPasswordValid,
      ),
    );

    final isPasswordEmpty = passwordTextEditingController.text.isEmpty;

    final isPasswordShown = ref.watch(
      registerControllerProvider.select(
        (value) => value.isPasswordShown,
      ),
    );

    final isRegistering = ref.watch(
      registerControllerProvider.select(
        (value) => value.isRegistering,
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
      isEnabled: !isRegistering,
      textAlign: TextAlign.start,
      hintText: ' ',
      obscureText: !isPasswordShown,
      maxLines: 1,
      prefixIconData: Icons.lock_outline_rounded,
      suffixIconData: isPasswordShown ? Icons.visibility : Icons.visibility_off,
      onSuffixIconTap: () {
        final controller = ref.read(
          registerControllerProvider.notifier,
        );
        controller.isFullScreenEnabledPasswordVisibility();
      },
      textInputAction: TextInputAction.done,
    );
  }
}
