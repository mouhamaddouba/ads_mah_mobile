import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_register_step_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/register_controller_provider.dart';

class RegisterStepDescriptionView extends ConsumerWidget {
  const RegisterStepDescriptionView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final step = ref.watch(
      registerControllerProvider.select(
        (value) => value.step,
      ),
    );

    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: AppTextWidget(
        switch (step) {
          AuthRegisterStepEnum.step01 => context.localization.pleaseEnterYourEmail,
          AuthRegisterStepEnum.step02 => context.localization.emailVerification,
          AuthRegisterStepEnum.step03 => context.localization.pleaseEnterYourPersonalInformation,
          AuthRegisterStepEnum.step04 => context.localization.pleaseEnterYourAddressForBetterContent,
          AuthRegisterStepEnum.step05 => context.localization.pleaseEnterYourNewPassword,
        },
        textColor: context.theme.colorScheme.onSurface,
        fontSize: AppDimensions.fontSize14,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}