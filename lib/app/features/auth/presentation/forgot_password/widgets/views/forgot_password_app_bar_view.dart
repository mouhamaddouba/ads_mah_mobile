import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/auth_forgot_password_step_enum.dart';
import '../../providers/forgot_password_controller_provider.dart';

class ForgotPasswordAppBarView extends StatelessWidget {
  const ForgotPasswordAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // Back
        const AppBackWidget(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Title
        AppTextWidget(
          context.localization.resetPassword,
          textAlign: TextAlign.start,
          fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
          textColor: context.theme.textTheme.headlineSmall!.color,
          fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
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