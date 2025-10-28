import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/values/enums/auth_register_step_enum.dart';
import '../../providers/register_controller_provider.dart';
import 'register_login_view.dart';
import 'step_01/register_step_01_view.dart';
import 'step_02/register_step_02_view.dart';
import 'step_03/register_step_03_view.dart';
import 'step_04/register_step_04_view.dart';
import 'step_05/register_step_05_view.dart';
import 'package:flutter/material.dart';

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

            return AppContainerWidget(
              color: context.theme.scaffoldBackgroundColor,
              borderRadius: AppDimensions.radius08,
              padding: const EdgeInsetsDirectional.all(
                AppDimensions.marginOrPadding16,
              ),
              child: switch (step) {
                AuthRegisterStepEnum.step01 => const RegisterStep01View(),
                AuthRegisterStepEnum.step02 => const RegisterStep02View(),
                AuthRegisterStepEnum.step03 => const RegisterStep03View(),
                AuthRegisterStepEnum.step04 => const RegisterStep04View(),
                AuthRegisterStepEnum.step05 => const RegisterStep05View(),
              },
            );
          },
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding30,
        ),

        // Login (only in first step)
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

            final isFirstStep = step.displayOrder == 1;

            return isFirstStep ? const RegisterLoginView() : const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
