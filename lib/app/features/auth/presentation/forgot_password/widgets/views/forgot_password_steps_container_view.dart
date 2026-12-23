import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/auth_forgot_password_step_enum.dart';
import '../../providers/forgot_password_controller_provider.dart';
import 'step_01/forgot_password_step_01_view.dart';
import 'step_02/forgot_password_step_02_view.dart';
import 'step_03/forgot_password_step_03_view.dart';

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

            return AnimatedSwitcher(
              duration: AppMotion.slow,
              switchInCurve: AppMotion.emphasized,
              switchOutCurve: AppMotion.emphasizedAccelerate,
              layoutBuilder: (current, previous) => Stack(
                alignment: Alignment.topCenter,
                children: [...previous, if (current != null) current],
              ),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween(begin: const Offset(0.12, 0), end: Offset.zero).animate(animation),
                  child: child,
                ),
              ),
              child: KeyedSubtree(
                key: ValueKey(step),
                child: switch (step) {
              AuthForgotPasswordStepEnum.step01 => const ForgotPasswordStep01View(),
              AuthForgotPasswordStepEnum.step02 => const ForgotPasswordStep02View(),
              AuthForgotPasswordStepEnum.step03 => const ForgotPasswordStep03View(),
              // AuthForgotPasswordStepEnum.step04 => const ForgotPasswordStep04View(),
                },
              ),
            );
          },
        ),
      ],
    );
  }
}