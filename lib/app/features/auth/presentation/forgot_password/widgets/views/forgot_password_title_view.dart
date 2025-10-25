import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_register_step_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/auth_forgot_password_step_enum.dart';
import '../../providers/forgot_password_controller_provider.dart';

class ForgotPasswordTitleView extends StatelessWidget {
  const ForgotPasswordTitleView({
    super.key,
  });

  @override
  Widget build(
    context,
  ) {
    return Row(
      children: [
        // Title
        AppTextWidget(
          context.localization.resetPassword,
          textColor: context.theme.colorScheme.primary,
          fontSize: AppDimensions.fontSize20,
          fontWeight: FontWeight.w600,
        ),

        // Spacer
        const Spacer(),

        // Step order
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? child,
          ) {
            final step = ref.watch(
              forgotPasswordControllerProvider.select(
                (value) => value.step,
              ),
            );

            return AppTextWidget(
              '${context.localization.step} ${step.displayOrder} / ${AuthForgotPasswordStepEnum.values.length}',
              textColor: context.theme.colorScheme.onSurface,
              fontSize: AppDimensions.fontSize14,
              fontWeight: FontWeight.w500,
            );
          },
        ),
      ],
    );
  }
}