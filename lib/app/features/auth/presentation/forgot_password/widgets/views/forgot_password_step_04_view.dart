import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/forgot_password_controller_provider.dart';

class ForgotPasswordStep04View extends ConsumerWidget {
  const ForgotPasswordStep04View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      children: [
        // Your password has been reset successfully
        AppTextWidget(
          context.localization.yourPasswordHasBeenResetSuccessfully,
          textAlign: TextAlign.center,
          fontSize: AppDimensions.fontSize14,
          fontWeight: FontWeight.w800,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        // Register
        AppButtonWidget(
          text: context.localization.backToLogin,
          isGradient: false,
          onPressed: () {
            final controller = ref.read(
              forgotPasswordControllerProvider.notifier,
            );

            controller.step04Next();
          },
        ),
      ],
    );
  }
}