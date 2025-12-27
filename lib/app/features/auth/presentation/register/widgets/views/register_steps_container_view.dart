import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/auth_register_step_enum.dart';
import '../../providers/register_controller_provider.dart';
import 'step_01/register_step_01_view.dart';
import 'step_02/register_step_02_view.dart';
import 'step_03/register_step_03_view.dart';
import 'step_04/register_step_04_view.dart';
import 'step_05/register_step_05_view.dart';

class RegisterStepsContainerView extends StatelessWidget {
  const RegisterStepsContainerView({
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
              registerControllerProvider.select(
                (value) => value.step,
              ),
            );

            return switch (step) {
              AuthRegisterStepEnum.step01 => const RegisterStep01View(),
              AuthRegisterStepEnum.step02 => const RegisterStep02View(),
              AuthRegisterStepEnum.step03 => const RegisterStep03View(),
              AuthRegisterStepEnum.step04 => const RegisterStep04View(),
              AuthRegisterStepEnum.step05 => const RegisterStep05View(),
            };
          },
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding30,
        ),

        // Login (only in first step)
        // Consumer(
        //   builder: (
        //     BuildContext context,
        //     WidgetRef ref,
        //     Widget? child,
        //   ) {
        //     final step = ref.watch(
        //       registerControllerProvider.select(
        //         (value) => value.step,
        //       ),
        //     );
        //
        //     final isFirstStep = step.displayOrder == 1;
        //
        //     return isFirstStep ? const RegisterLoginView() : const SizedBox.shrink();
        //   },
        // ),
      ],
    );
  }
}