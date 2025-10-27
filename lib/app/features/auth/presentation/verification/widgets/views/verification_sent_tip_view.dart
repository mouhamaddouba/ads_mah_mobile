import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class VerificationSentTipView extends StatelessWidget {
  final bool isMessageWithCheckSpam;

  const VerificationSentTipView({
    super.key,
    required this.isMessageWithCheckSpam,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppTextWidget(
      '${context.localization.weSentASixDigitCodeToYourEmail}${isMessageWithCheckSpam ? ', ${context.localization.pleaseCheckSpam}' : ''}',
      textAlign: TextAlign.center,
      fontSize: AppDimensions.fontSize14,
      fontWeight: FontWeight.w800,
      textColor: AppColors.yellow01,
    );
  }
}
