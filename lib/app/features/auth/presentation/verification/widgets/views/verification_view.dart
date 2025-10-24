import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/int_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_purpose_enum.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_pincode_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/info/app_phone_number_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:pinput/pinput.dart';

import '../../../../core/values/constants/auth_lengths.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';

import '../../hooks/verification_pincode_hook.dart';
import '../../providers/verification_controller_provider.dart';

class VerificationView extends StatefulHookConsumerWidget {
  // possible parameters here and callbacks
  final String email;
  final bool isMessageWithCheckSpam;
  final AuthOneTimePasswordPurposeEnum purpose;
  final int resendSeconds;
  final void Function()? onCodeSent;
  final void Function()? onCodeNotSent;
  final void Function(String pincode)? onVerified;
  final void Function()? onNotVerified;
  final void Function()? onBack;

  final void Function(bool isEmailVerified)? onEmailVerifiedChanged;

  const VerificationView({
    super.key,
    required this.email,
    this.isMessageWithCheckSpam = true,
    required this.purpose,
    this.resendSeconds = AppConstants.resendCodeExpirationSeconds,
    this.onCodeSent,
    this.onCodeNotSent,
    this.onVerified,
    this.onNotVerified,
    this.onBack,
    this.onEmailVerifiedChanged,
  });

  @override
  ConsumerState<VerificationView> createState() => _VerificationViewState();
}

class _VerificationViewState extends ConsumerState<VerificationView> {
  @override
  void initState() {
    super.initState();
    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          verificationControllerProvider.notifier,
        );
        controller.sendCode(
          email: widget.email,
          purpose: widget.purpose,
          resendSeconds: widget.resendSeconds,
          onSuccess: () async {
            widget.onCodeSent?.call();
          },
          onFailure: (message, dialogTypeEnum) async {
            widget.onCodeNotSent?.call();
          },
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final pincodeTextEditingController = useVerificationPincode(
      ref: ref,
    );

    final isEmailVerified = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isEmailVerified,
      ),
    );

    final isVerifyingEmail = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isVerifyingEmail,
      ),
    );

    final isSendingPincode = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isSendingPincode,
      ),
    );

    final pincode = ref.watch(
      verificationControllerProvider.select(
        (value) => value.pincode,
      ),
    );

    final isCodeResendTimerGoing = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isCodeResendTimerActive,
      ),
    );

    final remainingCodeResendTimerSeconds = ref.watch(
      verificationControllerProvider.select(
        (value) => value.remainingCodeResendTimerSeconds,
      ),
    );

    final isPincodeTried = pincode.length == AuthLengths.pincodeLength;
    final isLoading = isSendingPincode || isVerifyingEmail;
    final pincodeDoesNotMatch = isPincodeTried && !isLoading && !isEmailVerified;
    final canInputInPincode = isEmailVerified || !isCodeResendTimerGoing;
    final mustShowTimer = !isLoading && isCodeResendTimerGoing && !isEmailVerified;
    final canResendCode = !isLoading && !isCodeResendTimerGoing && !isEmailVerified;

    return Column(
      children: [
        // We sent you a 6-digits verification code
        AppTextWidget(
          '${context.localization.weSentASixDigitCodeToYourEmail}${widget.isMessageWithCheckSpam ? ', ${context.localization.pleaseCheckSpam}' : ''}',
          textAlign: TextAlign.center,
          fontSize: AppDimensions.fontSize14,
          fontWeight: FontWeight.w800,
          textColor: AppColors.yellow01,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Pincode
        // AppLabelValueWidget(
        //   valueWidget:
        AppPincodeWidget(
          controller: pincodeTextEditingController,
          textDirection: TextDirection.ltr,
          enabled: !canInputInPincode,
          length: AuthLengths.pincodeLength,
          onCompleted: (value) {
            final controller = ref.read(
              verificationControllerProvider.notifier,
            );

            controller.verifyCode(
              email: widget.email,
              onSuccess: () async {
                widget.onVerified?.call(pincode);
              },
              onFailure: (message, dialogTypeEnum) async {
                widget.onNotVerified?.call();
              },
            );
          },
        ),
        // isRequired: true,
        // label: context.localization.pincode,
        // ),

        // Space
        if (pincodeDoesNotMatch)
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

        // Pincode does not match
        if (pincodeDoesNotMatch)
          AppTextWidget(
            context.localization.pincodeDoesNotMatch,
            textAlign: TextAlign.center,
            textColor: context.theme.colorScheme.error,
            fontSize: AppDimensions.fontSize14,
            fontWeight: FontWeight.w800,
          ),

        // Space
        if (mustShowTimer)
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

        // Code valid for + resend timer
        if (mustShowTimer)
          AppTextWidget(
            '${context.localization.pincodeIsValidFor} ${remainingCodeResendTimerSeconds.formatSecondsToMinutesAndSeconds}',
            textAlign: TextAlign.center,
            fontSize: AppDimensions.fontSize14,
            fontWeight: FontWeight.w800,
            textColor: context.theme.textTheme.bodySmall!.color,
          ),

        // Resend code text
        // if (canResendCode)
        //   Padding(
        //     padding: EdgeInsetsDirectional.only(
        //       top: pincodeDoesNotMatch ? AppDimensions.marginOrPadding06 : AppDimensions.marginOrPadding24,
        //     ),
        //     child: AppTextWidget(
        //       context.localization.resendCode,
        //       textColor: AppColors.blue01,
        //       fontSize: AppDimensions.fontSize14,
        //       fontWeight: FontWeight.w500,
        //       onTap: () {
        //
        //       },
        //     ),
        //   ),

        // Code confirmed
        // AppTextWidget(
        //   isEmailConfirmed ? context.localization.confirmed : context.localization.notConfirmed,
        //   textColor: isEmailConfirmed ? AppColors.green02 : AppColors.red01,
        //   fontSize: AppDimensions.fontSize14,
        //   fontWeight: FontWeight.w500,
        // ),

        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Loading circle
        if (isLoading)
          AppProgressWidget(
            color: context.theme.colorScheme.primary,
            size: AppDimensions.circleSize44,
          ),

        // Step navigation
        if (!isLoading)
          Row(
            spacing: AppDimensions.marginOrPadding10,
            children: [
              // Back
              if (widget.onBack != null && !isCodeResendTimerGoing)
                Expanded(
                  flex: 1,
                  child: AppButtonWidget(
                    text: context.localization.back,
                    textColor: context.theme.colorScheme.onSurface,
                    color: context.theme.colorScheme.surface,
                    isGradient: false,
                    onPressed: () {
                      widget.onBack!();
                    },
                  ),
                ),

              // Resend code
              if (canResendCode)
                Expanded(
                  flex: 2,
                  child: AppButtonWidget(
                    text: context.localization.resendCode,
                    isGradient: false,
                    onPressed: () {
                      final controller = ref.read(
                        verificationControllerProvider.notifier,
                      );

                      controller.sendCode(
                        email: widget.email,
                        purpose: widget.purpose,
                        resendSeconds: widget.resendSeconds,
                        onSuccess: () async {
                          widget.onCodeSent?.call();
                        },
                        onFailure: (message, dialogTypeEnum) async {
                          widget.onCodeNotSent?.call();
                        },
                      );

                      pincodeTextEditingController.clear();
                    },
                  ),
                ),
            ],
          ),
      ],
    );
  }
}