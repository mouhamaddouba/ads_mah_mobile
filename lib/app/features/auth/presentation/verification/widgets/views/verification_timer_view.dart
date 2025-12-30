import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/int_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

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
    final remainingCodeResendTimerSeconds = ref.watch(
      verificationControllerProvider.select(
        (value) => value.remainingCodeResendTimerSeconds,
      ),
    );

    return AppTextWidget(
      '${context.localization.pinCodeIsValidFor} ${remainingCodeResendTimerSeconds.formatSecondsToMinutesAndSeconds}',
      textAlign: TextAlign.center,
      fontSize: AppDimensions.fontSize14,
      fontWeight: FontWeight.w800,
      textColor: context.theme.textTheme.bodySmall!.color,
    );
  }
}