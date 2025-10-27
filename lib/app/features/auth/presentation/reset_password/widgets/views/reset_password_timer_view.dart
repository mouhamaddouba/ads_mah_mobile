import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/int_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_fonts.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/reset_password/providers/reset_password_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/reset_password/routing/reset_password_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/constants/auth_constants.dart';

class ResetPasswordTimerView extends ConsumerWidget {
  const ResetPasswordTimerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final phoneNumberOrEmail = ref.watch(
      resetPasswordControllerProvider.select(
        (value) => value.phoneNumberOrEmail,
      ),
    );

    final title = phoneNumberOrEmail.contains(
      '@',
    )
        ? context.localization.codeSentToEmail
        : context.localization.codeSentToPhoneNumber;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Title & Space & Phone number or email
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? widget,
          ) {
            return Column(
              children: [
                // Title
                AppTextWidget(
                  title,
                  textAlign: TextAlign.start,
                  textColor: context.theme.colorScheme.onPrimary,
                  isFlexible: true,
                  onTap: () {
                    context.toContactUs();
                  },
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Phone number or email
                AppTextWidget(
                  phoneNumberOrEmail,
                  textAlign: TextAlign.start,
                  textColor: context.theme.colorScheme.onPrimary,
                  fontSize: AppDimensions.fontSize16,
                  fontWeight: FontWeight.bold,
                ),
              ],
            );
          },
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Timer
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? widget,
          ) {
            final remainingSeconds = ref.watch(
              resetPasswordControllerProvider.select(
                (value) => value.remainingSeconds,
              ),
            );

            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Resend code
                AppTextWidget(
                  context.localization.resendCode,
                  fontSize: AppDimensions.fontSize16,
                  textColor: context.theme.colorScheme.primary,
                  textStyle: TextStyle(
                    fontSize: AppDimensions.fontSize16,
                    color: remainingSeconds > 0 ? AppColors.gray01 : context.theme.colorScheme.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: remainingSeconds > 0 ? AppColors.gray01 : context.theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                    fontFamily: AppFonts.family,
                  ),
                  onTap: () {
                    if (remainingSeconds == 0) {
                      final controller = ref.read(
                        resetPasswordControllerProvider.notifier,
                      );

                      controller.forgotPassword(
                        onFailure: (
                          String message,
                          DialogTypeEnum dialogTypeEnum,
                        ) async {
                          await context.showAlertDialog(
                            message: message,
                            dialogTypeEnum: dialogTypeEnum,
                            onOk: () {
                              context.pop();
                            },
                          );
                        },
                      );

                      controller.startTimer(
                        seconds: AuthConstants.resendCodeExpirationSeconds,
                      );
                    }
                  },
                  children: remainingSeconds == 0
                      ? null
                      : [
                          AppTextWidget(
                            '  ${remainingSeconds.formatSecondsToMinutesAndSeconds}',
                            fontSize: AppDimensions.fontSize16,
                            textColor: context.theme.colorScheme.primary,
                          ),
                        ],
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
