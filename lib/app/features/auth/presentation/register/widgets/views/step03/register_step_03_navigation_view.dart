import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/register_controller_provider.dart';

class RegisterStep03NavigationView extends ConsumerWidget {
  const RegisterStep03NavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isFirstNameValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.isFirstNameValid,
      ),
    );

    final isLastNameValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.isLastNameValid,
      ),
    );

    final isUsernameValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.isUsernameValid,
      ),
    );

    final isDateOfBirthValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.isDateOfBirthValid,
      ),
    );

    final isBioValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.isBioValid,
      ),
    );

    final isInputValid = isFirstNameValid && isLastNameValid && isUsernameValid && isDateOfBirthValid && isBioValid;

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
                registerControllerProvider.notifier,
              );
              controller.step03Back();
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
            disabled: !isInputValid,
            isGradient: false,
            onPressed: () {
              final controller = ref.read(
                registerControllerProvider.notifier,
              );
              controller.step03Next();
            },
          ),
        ),
      ],
    );
  }
}
