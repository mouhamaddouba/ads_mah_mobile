import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_field_widget.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../hooks/register_password_confirm_hook.dart';
import '../../../providers/register_controller_provider.dart';

class RegisterStep05PasswordConfirmView extends HookConsumerWidget {
  const RegisterStep05PasswordConfirmView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final passwordConfirm = ref.watch(
      registerControllerProvider.select(
        (value) => value.passwordConfirm,
      ),
    );

    final password = ref.watch(
      registerControllerProvider.select(
        (value) => value.password,
      ),
    );

    final passwordConfirmTextEditingController = useRegisterPasswordConfirm(
      ref: ref,
      initialText: passwordConfirm,
    );

    final isPasswordRepeatedCorrectly = ref.read(
      registerControllerProvider.select(
        (value) => value.isPasswordRepeatedCorrectly,
      ),
    );

    final isPasswordConfirmEmpty = passwordConfirmTextEditingController.text.isEmpty;

    final isPasswordConfirmShown = ref.watch(
      registerControllerProvider.select(
        (value) => value.isPasswordConfirmShown,
      ),
    );

    final isRegistering = ref.watch(
      registerControllerProvider.select(
        (value) => value.isRegistering,
      ),
    );

    return AuthFieldWidget(
      label: context.localization.confirmPassword,
      isRequired: true,
      description: isPasswordConfirmEmpty
          ? null
          : isPasswordRepeatedCorrectly
              ? null
              : context.localization.passwordDoesntMatch,
      descriptionColor: context.theme.colorScheme.error,
      text: passwordConfirm,
      textController: passwordConfirmTextEditingController,
      isEnabled: !isRegistering,
      textAlign: TextAlign.start,
      hintText: ' ',
      obscureText: !isPasswordConfirmShown,
      maxLines: 1,
      prefixIconData: Icons.lock_outline_rounded,
      suffixIconData: isPasswordConfirmShown ? Icons.visibility : Icons.visibility_off,
      onSuffixIconTap: () {
        final controller = ref.read(
          registerControllerProvider.notifier,
        );
        controller.isFullScreenEnabledPasswordConfirmVisibility();
      },
      textInputAction: TextInputAction.done,
    );
  }
}
