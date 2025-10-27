import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_pin_code_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/constants/auth_constants.dart';
import '../../hooks/verification_pin_code_hook.dart';
import '../../providers/verification_controller_provider.dart';

class VerificationPinCodeView extends HookConsumerWidget {
  final TextEditingController pinCodeTextEditingController;

  const VerificationPinCodeView({
    required this.pinCodeTextEditingController,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEmailVerified = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isEmailVerified,
      ),
    );

    final isCodeResendTimerGoing = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isCodeResendTimerActive,
      ),
    );

    final canInputInPinCode = isEmailVerified || !isCodeResendTimerGoing;

    return
        // AppLabelValueWidget(
        //   valueWidget:
        AppPinCodeWidget(
      controller: pinCodeTextEditingController,
      textDirection: TextDirection.ltr,
      enabled: !canInputInPinCode,
      length: AuthConstants.pinCodeLength,
      onCompleted: (
        String value,
      ) {
        final controller = ref.read(
          verificationControllerProvider.notifier,
        );
        controller.verifyCode();
      },
    );
    // isRequired: true,
    // label: context.localization.pinCode,
    // ),
  }
}
