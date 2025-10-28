import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/values/enums/auth_forgot_password_step_enum.dart';
import '../../providers/forgot_password_controller_provider.dart';
import 'package:flutter/material.dart';

import 'step_01/forgot_password_step_01_view.dart';
import 'step_02/forgot_password_step_02_view.dart';
import 'step_03/forgot_password_step_03_view.dart';
import 'step_04/forgot_password_step_04_view.dart';

class ForgotPasswordStepsContainerView extends StatelessWidget {
  const ForgotPasswordStepsContainerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Step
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

            return AppContainerWidget(
              color: context.theme.scaffoldBackgroundColor,
              borderRadius: AppDimensions.radius08,
              padding: const EdgeInsetsDirectional.all(
                AppDimensions.marginOrPadding16,
              ),
              child: switch (step) {
                AuthForgotPasswordStepEnum.step01 => const ForgotPasswordStep01View(),
                AuthForgotPasswordStepEnum.step02 => const ForgotPasswordStep02View(),
                AuthForgotPasswordStepEnum.step03 => const ForgotPasswordStep03View(),
                AuthForgotPasswordStepEnum.step04 => const ForgotPasswordStep04View(),
              },
            );
          },
        ),
      ],
    );
  }
}
