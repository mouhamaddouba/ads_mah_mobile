import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/register_controller_provider.dart';

class RegisterStep05NavigationView extends ConsumerWidget {
  const RegisterStep05NavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isPasswordRepeatedCorrectly = ref.watch(
      registerControllerProvider.select(
        (value) => value.isPasswordRepeatedCorrectly,
      ),
    );

    final isPasswordValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.isPasswordValid,
      ),
    );

    final isInputValid = isPasswordValid && isPasswordRepeatedCorrectly;

    final isRegistering = ref.watch(
      registerControllerProvider.select(
        (value) => value.isRegistering,
      ),
    );

    return Row(
      children: [
        // Back
        if (!isRegistering)
          Expanded(
            flex: 1,
            child: AppButtonWidget(
              text: context.localization.back,
              textColor: context.theme.colorScheme.onSurface,
              color: context.theme.colorScheme.secondary,
              isGradient: false,
              onPressed: () {
                final controller = ref.read(
                  registerControllerProvider.notifier,
                );
                controller.step05Back();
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
            text: isRegistering ? '' : context.localization.createAccount,
            icon: !isRegistering
                ? null
                : AppProgressWidget(
                    size: AppDimensions.circleSize20,
                    lineWidth: AppDimensions.thickness03,
                    color: context.theme.colorScheme.surface,
                  ),
            disabled: !isInputValid,
            isGradient: false,
            onPressed: () {
              final controller = ref.read(
                registerControllerProvider.notifier,
              );
              controller.step05Next(
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  context.showAlertDialog(
                    dialogTypeEnum: dialogTypeEnum,
                    message: message,
                    onClose: () {},
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}