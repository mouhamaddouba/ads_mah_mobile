import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/security_controller_provider.dart';

class SecurityPasswordChangeCurrentPasswordWrongView extends ConsumerWidget {
  const SecurityPasswordChangeCurrentPasswordWrongView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isCurrentPasswordWrong = ref.watch(
      securityControllerProvider.select(
        (value) => value.isCurrentPasswordWrong,
      ),
    );

    if (!isCurrentPasswordWrong) {
      return SizedBox.shrink();
    }

    // Submit button
    return AppTextWidget(
      context.localization.currentPasswordIsWrong,
      textAlign: TextAlign.center,
      textColor: context.theme.colorScheme.error,
      fontSize: AppDimensions.fontSize14,
      fontWeight: FontWeight.w800,
    );
  }
}