import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_field_widget.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../hooks/register_email_hook.dart';
import '../../../providers/register_controller_provider.dart';

class RegisterStep01EmailView extends HookConsumerWidget {
  const RegisterStep01EmailView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final email = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.email,
      ),
    );

    final emailTextEditingController = useRegisterEmail(
      ref: ref,
      initialText: email,
    );

    final isEmailValid = ref.read(
      registerControllerProvider.select(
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
