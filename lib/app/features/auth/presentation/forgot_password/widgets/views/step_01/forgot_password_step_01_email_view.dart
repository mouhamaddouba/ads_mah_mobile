import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_field_widget.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/forgot_password/hooks/forgot_password_email_hook.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/forgot_password_controller_provider.dart';

class ForgotPasswordStep01EmailView extends HookConsumerWidget {
  const ForgotPasswordStep01EmailView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final email = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.user.email,
      ),
    );

    final emailTextEditingController = useForgotPasswordEmail(
      ref: ref,
      initialText: email,
    );

    final isEmailValid = ref.read(
      forgotPasswordControllerProvider.select(
        (value) => value.user.isEmailValid,
      ),
    );

    final isEmailEmpty = emailTextEditingController.text.isEmpty;

    return AuthFieldWidget(
      label: context.localization.email,
      isRequired: true,
      description: isEmailEmpty
          ? null
          : isEmailValid
              ? null
              : context.localization.invalidEmail,
      descriptionColor: context.theme.colorScheme.error,
      text: email,
      textController: emailTextEditingController,
      hintText: ' ',
      prefixIconData: Icons.mail_outline_rounded,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.emailAddress,
    );
  }
}
