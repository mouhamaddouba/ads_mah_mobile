import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/extensions/int_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_fonts.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/confirm_account/providers/confirm_account_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/constants/auth_constants.dart';

class ConfirmAccountResendPhoneNumberTimerView extends ConsumerWidget {
  const ConfirmAccountResendPhoneNumberTimerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final remainingPhoneNumberTimerSeconds = ref.watch(
      confirmAccountControllerProvider.select(
        (value) => value.remainingPhoneNumberTimerSeconds,
      ),
    );

    final isPhoneNumberConfirmed = ref.watch(
      confirmAccountControllerProvider.select(
        (value) => value.isPhoneNumberConfirmed,
      ),
    );

    final isResendingPhoneNumberCode = ref.watch(
      confirmAccountControllerProvider.select(
        (value) => value.isResendingPhoneNumberCode,
      ),
    );

    final controller = ref.read(
      confirmAccountControllerProvider.notifier,
    );

    return !isPhoneNumberConfirmed
        ? Row(
            children: [
              // Resend code
              AppTextWidget(
                context.localization.didNotGetTheCodeResend,
                fontSize: AppDimensions.fontSize12,
                textColor: context.theme.textTheme.labelMedium!.color,
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding06,
              ),

              // Resend code
              AppTextWidget(
                context.localization.resendCode,
                textStyle: TextStyle(
                  fontSize: AppDimensions.fontSize12,
                  color: (remainingPhoneNumberTimerSeconds > 0 || isResendingPhoneNumberCode) ? AppColors.gray02 : context.theme.colorScheme.primary,
                  decoration: TextDecoration.underline,
                  decorationColor:
                      (remainingPhoneNumberTimerSeconds > 0 || isResendingPhoneNumberCode) ? AppColors.gray02 : context.theme.colorScheme.primary,
                  fontFamily: AppFonts.family,
                ),
                onTap: () {
                  if (remainingPhoneNumberTimerSeconds == 0) {
                    controller.sendCode(
                      byEmail: false,
                      seconds: AuthConstants.resendCodeExpirationSeconds,
                      onFailure: (
                        String message,
                        DialogTypeEnum dialogTypeEnum,
                      ) async {
                        await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
                      },
                    );
                  }
                },
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding06,
              ),

              // Loading
              if (isResendingPhoneNumberCode)
                const AppProgressWidget(
                  size: AppDimensions.spinSize14,
                ),

              // Timer
              if (!isResendingPhoneNumberCode && remainingPhoneNumberTimerSeconds > 0)
                AppTextWidget(
                  remainingPhoneNumberTimerSeconds.formatSecondsToMinutesAndSeconds,
                  fontSize: AppDimensions.fontSize12,
                  textColor: context.theme.colorScheme.primary,
                ),
            ],
          )
        : const SizedBox.shrink();
  }
}
