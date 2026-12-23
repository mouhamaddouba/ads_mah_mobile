import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_primary_button_widget.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/verification_controller_provider.dart';

class VerificationControlsView extends ConsumerWidget {
  final void Function()? onBack;
  final TextEditingController pinCodeTextEditingController;

  const VerificationControlsView({
    super.key,
    this.onBack,
    required this.pinCodeTextEditingController,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEmailVerified = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isEmailVerified,
      ),
    );

    final isCodeResendTimerActive = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isCodeResendTimerActive,
      ),
    );

    final isVerifyingEmail = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isVerifyingEmail,
      ),
    );

    final isSendingPinCode = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isSendingPinCode,
      ),
    );

    final isLoading = isSendingPinCode || isVerifyingEmail;
    final canResendCode = !isLoading && !isCodeResendTimerActive && !isEmailVerified;

    // Loading circle
    if (isLoading) {
      return const Center(
        child: AppProgressWidget(),
      );
    }

    // Controls
    return Row(
      spacing: AppDimensions.marginOrPadding10,
      children: [
        // Back
        if (onBack != null
            // && !isCodeResendTimerActive
            )
          Expanded(
            flex: 1,
            child: AuthPrimaryButtonWidget(
              label: context.localization.back,
              onPressed: () {
                onBack!();
              },
              tonal: true,
            ),
          ),

        // Resend code
        if (canResendCode)
          Expanded(
            flex: 2,
            child: AuthPrimaryButtonWidget(
              label: context.localization.resendCode,
              onPressed: () {
                final controller = ref.read(
                  verificationControllerProvider.notifier,
                );
                controller.sendCode(
                  onFailure: (
                    String message,
                    DialogTypeEnum dialogTypeEnum,
                  ) async {
                    await context.showAlertDialog<void>(
                      message: message,
                      dialogTypeEnum: dialogTypeEnum,
                      onOk: () {
                        ref.router.pop();
                      },
                    );
                  },
                );

                pinCodeTextEditingController.clear();
              },
            ),
          ),
      ],
    );
  }
}
