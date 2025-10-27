import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/int_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_pin_code_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/constants/auth_constants.dart';
import '../../hooks/verification_pin_code_hook.dart';
import '../../providers/verification_controller_provider.dart';

class VerificationTimerView extends ConsumerWidget {
  const VerificationTimerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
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

    final remainingCodeResendTimerSeconds = ref.watch(
      verificationControllerProvider.select(
        (value) => value.remainingCodeResendTimerSeconds,
      ),
    );

    final isCodeResendTimerActive = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isCodeResendTimerActive,
      ),
    );

    final isLoading = isSendingPinCode || isVerifyingEmail;
    final isCodeTimerActive = !isLoading && isCodeResendTimerActive && !isEmailVerified;

    if (!isCodeTimerActive) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsetsDirectional.only(
        top: AppDimensions.marginOrPadding24,
      ),
      child: AppTextWidget(
        '${context.localization.pinCodeIsValidFor} ${remainingCodeResendTimerSeconds.formatSecondsToMinutesAndSeconds}',
        textAlign: TextAlign.center,
        fontSize: AppDimensions.fontSize14,
        fontWeight: FontWeight.w800,
        textColor: context.theme.textTheme.bodySmall!.color,
      ),
    );
  }
}
