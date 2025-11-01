import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/security_two_factor_authentication_step_enum.dart';
import '../../../providers/security_controller_provider.dart';
import 'step_01/security_two_factor_authentication_step_01_view.dart';
import 'step_02/security_two_factor_authentication_step_02_view.dart';
import 'step_03/security_two_factor_authentication_step_03_view.dart';

class SecurityTwoFactorAuthenticationStepsContainerView extends ConsumerWidget {
  const SecurityTwoFactorAuthenticationStepsContainerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final step = ref.watch(
      securityControllerProvider.select(
        (value) => value.twoFactorAuthStep,
      ),
    );

    return switch (step) {
      SecurityTwoFactorAuthenticationStepEnum.step01 => const SecurityTwoFactorAuthenticationStep01View(),
      SecurityTwoFactorAuthenticationStepEnum.step02 => const SecurityTwoFactorAuthenticationStep02View(),
      SecurityTwoFactorAuthenticationStepEnum.step03 => const SecurityTwoFactorAuthenticationStep03View(),
    };
  }
}