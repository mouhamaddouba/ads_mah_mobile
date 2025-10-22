import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_register_step_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/auth_forgot_password_step_enum.dart';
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
    final step = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.step,
      ),
    );

    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: AppTextWidget(
        switch (step) {
          AuthForgotPasswordStepEnum.step01 => context.localization.pleaseEnterYourEmail,
          AuthForgotPasswordStepEnum.step02 => context.localization.emailVerification,
          AuthForgotPasswordStepEnum.step03 => context.localization.newPassword,
          AuthForgotPasswordStepEnum.step04 => context.localization.continueWord,
        },
        textColor: context.theme.colorScheme.onSurface,
        fontSize: AppDimensions.fontSize14,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}