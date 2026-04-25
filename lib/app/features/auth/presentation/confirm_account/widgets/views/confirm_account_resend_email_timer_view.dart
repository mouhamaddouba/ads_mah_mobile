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

class ConfirmAccountResendEmailTimerView extends ConsumerWidget {
  const ConfirmAccountResendEmailTimerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final remainingEmailTimerSeconds = ref.watch(
      confirmAccountControllerProvider.select(
        (value) => value.remainingEmailTimerSeconds,
      ),
    );

    final isEmailConfirmed = ref.watch(
      confirmAccountControllerProvider.select(
        (value) => value.isEmailConfirmed,
      ),
    );

    final isResendingEmailCode = ref.watch(
      confirmAccountControllerProvider.select(
        (value) => value.isResendingEmailCode,
      ),
    );

    final controller = ref.read(
      confirmAccountControllerProvider.notifier,
    );

    if (isEmailConfirmed) {
      return const SizedBox.shrink();
    }

    return Row(
      children: [
        // Did not get the code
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
            color: (remainingEmailTimerSeconds > 0 || isResendingEmailCode) ? AppColors.gray02 : context.theme.colorScheme.primary,
            decoration: TextDecoration.underline,
            decorationColor: (remainingEmailTimerSeconds > 0 || isResendingEmailCode) ? AppColors.gray02 : context.theme.colorScheme.primary,
            fontFamily: AppFonts.family,
          ),
          onTap: () {
            if (remainingEmailTimerSeconds == 0) {
              controller.sendCode(
                byEmail: true,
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
        if (isResendingEmailCode)
          const AppProgressWidget(
            size: AppDimensions.spinSize14,
          ),

        // Timer
        if (!isResendingEmailCode && remainingEmailTimerSeconds > 0)
          AppTextWidget(
            remainingEmailTimerSeconds.formatSecondsToMinutesAndSeconds,
            fontSize: AppDimensions.fontSize12,
            textColor: context.theme.colorScheme.primary,
          ),
      ],
    );
  }
}