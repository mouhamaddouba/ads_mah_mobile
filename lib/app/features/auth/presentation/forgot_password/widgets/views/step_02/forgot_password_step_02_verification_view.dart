import 'package:ads_mah_mobile/app/features/auth/presentation/verification/verification_view.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/enums/auth_one_time_password_purpose_enum.dart';
import '../../../providers/forgot_password_controller_provider.dart';

class ForgotPasswordStep02VerificationView extends ConsumerWidget {
  const ForgotPasswordStep02VerificationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final email = ref.read(
      forgotPasswordControllerProvider.select(
        (value) => value.user.email,
      ),
    );

    return VerificationView(
      email: email,
      purpose: AuthOneTimePasswordPurposeEnum.resetPassword,
      onVerified: (
        String pinCode,
      ) {
        final controller = ref.read(
          forgotPasswordControllerProvider.notifier,
        );
        controller.updatePinCode(
          pinCode: pinCode,
        );
        controller.step02Next();
      },
      onCodeNotSent: () {
        final controller = ref.read(
          forgotPasswordControllerProvider.notifier,
        );
        controller.step02Back();
      },
      onBack: () {
        final controller = ref.read(
          forgotPasswordControllerProvider.notifier,
        );
        controller.step02Back();
      },
    );
  }
}