import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_pin_code_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/constants/auth_constants.dart';
import '../../hooks/verification_pin_code_hook.dart';
import '../../providers/verification_controller_provider.dart';

class VerificationNotMatchTipView extends ConsumerWidget {
  const VerificationNotMatchTipView({
    super.key,
  });
  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final pinCode = ref.read(
      verificationControllerProvider.select(
        (value) => value.pinCode,
      ),
    );

    final isVerifyingEmail = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isVerifyingEmail,
      ),
    );

    final isEmailVerified = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isEmailVerified,
      ),
    );

    final isSendingPinCode = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isSendingPinCode,
      ),
    );

    final isPinCodeTried = pinCode.length == AuthConstants.pinCodeLength;

    final isLoading = isSendingPinCode || isVerifyingEmail;
    final pinCodeDoesNotMatch = isPinCodeTried && !isLoading && !isEmailVerified;

    if (!pinCodeDoesNotMatch) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsetsDirectional.only(
        top: AppDimensions.marginOrPadding24,
      ),
      child: AppTextWidget(
        context.localization.pinCodeDoesNotMatch,
        textAlign: TextAlign.center,
        textColor: context.theme.colorScheme.error,
        fontSize: AppDimensions.fontSize14,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}
