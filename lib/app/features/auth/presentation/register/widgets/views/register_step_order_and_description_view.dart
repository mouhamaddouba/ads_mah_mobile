import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_register_step_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/register_controller_provider.dart';
import 'register_step_01_view.dart';
import 'register_step_02_view.dart';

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
          AuthRegisterStepEnum.step03 => context.localization.personalInformation,
          AuthRegisterStepEnum.step04 => context.localization.improvingContentRelativityOptional,
          AuthRegisterStepEnum.step05 => context.localization.password,
        },
        textColor: context.theme.colorScheme.onSurface,
        fontSize: AppDimensions.fontSize14,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}