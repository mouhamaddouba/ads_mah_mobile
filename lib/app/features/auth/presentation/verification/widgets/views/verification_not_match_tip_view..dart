import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class VerificationNotMatchTipView extends ConsumerWidget {
  const VerificationNotMatchTipView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppTextWidget(
      context.localization.pinCodeDoesNotMatch,
      textAlign: TextAlign.center,
      textColor: context.theme.colorScheme.error,
      fontSize: AppDimensions.fontSize14,
      fontWeight: FontWeight.w800,
    );
  }
}