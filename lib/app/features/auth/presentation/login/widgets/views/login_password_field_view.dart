import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/hooks/login_password_hook.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/providers/login_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LoginPasswordFieldView extends HookConsumerWidget {
  const LoginPasswordFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final password = ref.watch(
      loginControllerProvider.select(
        (value) => value.password,
      ),
    );

    final passwordTextEditingController = useLoginPassword(
      ref: ref,
      initialText: password,
    );

    final isPasswordValid = ref.read(
      loginControllerProvider.select(
        (value) => value.isPasswordValid,
      ),
    );

    final isPasswordEmpty = passwordTextEditingController.text.isEmpty;

    final isPasswordShown = ref.watch(
      loginControllerProvider.select(
        (value) => value.isPasswordShown,
      ),
    );

    final isLoggingIn = ref.watch(
      loginControllerProvider.select(
        (value) => value.isLoggingIn,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.newPassword,
      valueWidget: AppTextFieldWidget(
        text: password,
        textController: passwordTextEditingController,
        isEnabled: !isLoggingIn,
        textAlign: TextAlign.start,
        hintText: ' ',
        obscureText: !isPasswordShown,
        maxLines: 1,
        prefixIconData: Icons.lock,
        suffixIconData: isPasswordShown ? Icons.visibility : Icons.visibility_off,
        onSuffixIconTap: () {
          final controller = ref.read(
            loginControllerProvider.notifier,
          );
          controller.isFullScreenEnabledPasswordVisibility();
        },
        textInputAction: TextInputAction.done,
      ),
      isRequired: true,
      description: isPasswordEmpty
          ? null
          : isPasswordValid
              ? null
              : context.localization.invalidPassword,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}