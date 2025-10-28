import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/forgot_password_controller_provider.dart';

class ForgotPasswordStep01NavigationView extends ConsumerWidget {
  const ForgotPasswordStep01NavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEmailValid = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.user.isEmailValid,
      ),
    );

    return Row(
      children: [
        // Back
        Expanded(
          flex: 1,
          child: AppButtonWidget(
            text: context.localization.back,
            textColor: context.theme.colorScheme.onSurface,
            color: context.theme.colorScheme.surface,
            isGradient: false,
            onPressed: () {
              final controller = ref.read(
                forgotPasswordControllerProvider.notifier,
              );
              controller.step01Back();
            },
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Next
        Expanded(
          flex: 2,
          child: AppButtonWidget(
            text: context.localization.next,
            isGradient: false,
            disabled: !isEmailValid,
            onPressed: () {
              final controller = ref.read(
                forgotPasswordControllerProvider.notifier,
              );
              controller.step01Next();
            },
          ),
        ),
      ],
    );
  }
}
