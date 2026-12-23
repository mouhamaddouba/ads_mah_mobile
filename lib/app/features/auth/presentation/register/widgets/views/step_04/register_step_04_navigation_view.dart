import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_primary_button_widget.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/register_controller_provider.dart';

class RegisterStep04NavigationView extends ConsumerWidget {
  const RegisterStep04NavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isResidenceLocationValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.isResidenceLocationValid,
      ),
    );

    final isInputValid = isResidenceLocationValid;

    return Row(
      children: [
        // Back
        Expanded(
          flex: 1,
          child: AuthPrimaryButtonWidget(
            label: context.localization.back,
            onPressed: () {
              final controller = ref.read(
                registerControllerProvider.notifier,
              );
              controller.step04Back();
            },
            tonal: true,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Next
        Expanded(
          flex: 2,
          child: AuthPrimaryButtonWidget(
            label: context.localization.next,
            onPressed: () {
              final controller = ref.read(
                registerControllerProvider.notifier,
              );
              controller.step04Next();
            },
            disabled: !isInputValid,
          ),
        ),
      ],
    );
  }
}
