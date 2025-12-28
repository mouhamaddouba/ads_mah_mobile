import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/forgot_password_controller_provider.dart';
import 'forgot_password_two_factor_authentication_login_view.dart';

class ForgotPasswordStep05NavigationView extends ConsumerWidget {
  const ForgotPasswordStep05NavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isPasswordRepeatedCorrectly = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.isPasswordRepeatedCorrectly,
      ),
    );

    final isPasswordValid = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.isPasswordValid,
      ),
    );

    final isInputValid = isPasswordValid && isPasswordRepeatedCorrectly;

    final isResettingPassword = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.isResettingPassword,
      ),
    );

    if (isResettingPassword) {
      return const Center(
        child: AppProgressWidget(
          size: AppDimensions.circleSize44,
        ),
      );
    }

    return Row(
      children: [
        // Back
        Expanded(
          flex: 1,
          child: AppButtonWidget(
            text: context.localization.back,
            textColor: context.theme.colorScheme.onSurface,
            color: context.theme.colorScheme.secondary,
            isGradient: false,
            onPressed: () {
              final controller = ref.read(
                forgotPasswordControllerProvider.notifier,
              );
              controller.step03Back();
            },
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Reset
        Expanded(
          flex: 2,
          child: AppButtonWidget(
            text: context.localization.reset,
            disabled: !isInputValid,
            isGradient: false,
            onPressed: () {
              final controller = ref.read(
                forgotPasswordControllerProvider.notifier,
              );
              controller.resetPassword(
                onSuccess: (
                  bool isTwoFactorAuthenticationRequired,
                  String message,
                ) async {
                  if (isTwoFactorAuthenticationRequired) {
                    await context.showAlertDialog(
                      dialogTypeEnum: DialogTypeEnum.neutral,
                      content: ForgotPasswordTwoFactorAuthenticationLoginView(),
                      onClose: () async {
                        // log out forcefully
                      },
                    );
                  }
                },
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