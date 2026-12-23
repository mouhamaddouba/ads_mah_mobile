import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_forgot_password_step_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_step_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/forgot_password_controller_provider.dart';

class ForgotPasswordStepDescriptionView extends ConsumerWidget {
  const ForgotPasswordStepDescriptionView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final step = ref.watch(forgotPasswordControllerProvider.select((value) => value.step));

    return AuthStepHeaderWidget(
      current: step.index + 1,
      total: AuthForgotPasswordStepEnum.values.length,
      description: switch (step) {
        AuthForgotPasswordStepEnum.step01 => context.localization.pleaseEnterYourEmail,
        AuthForgotPasswordStepEnum.step02 => context.localization.emailVerification,
        AuthForgotPasswordStepEnum.step03 => context.localization.pleaseEnterYourNewPasswordInTheFields,
      },
    );
  }
}
