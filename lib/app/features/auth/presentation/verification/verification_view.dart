import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_one_time_password_purpose_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/constants/auth_constants.dart';
import 'hooks/verification_pin_code_hook.dart';
import 'providers/verification_controller_provider.dart';
import 'widgets/views/verification_controls_view.dart';
import 'widgets/views/verification_not_match_tip_view..dart';
import 'widgets/views/verification_pin_code_view.dart';
import 'widgets/views/verification_sent_tip_view.dart';
import 'widgets/views/verification_timer_view.dart';

class VerificationView extends StatefulHookConsumerWidget {
  // possible parameters here and callbacks
  final String email;
  final bool isMessageWithCheckSpam;
  final AuthOneTimePasswordPurposeEnum purpose;
  final int resendSeconds;
  final void Function()? onCodeSent;
  final void Function()? onCodeNotSent;
  final void Function(
    String pinCode,
  )? onVerified;
  final void Function()? onNotVerified;
  final void Function()? onBack;

  final void Function(
    bool isEmailVerified,
  )? onEmailVerifiedChanged;

  const VerificationView({
    super.key,
    required this.email,
    this.isMessageWithCheckSpam = true,
    required this.purpose,
    this.resendSeconds = AuthConstants.resendCodeExpirationSeconds,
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
      callback: () async {
        final controller = ref.read(
          verificationControllerProvider.notifier,
        );
        await controller.afterViewReady(
          email: widget.email,
          isMessageWithCheckSpam: widget.isMessageWithCheckSpam,
          purpose: widget.purpose,
          resendSeconds: widget.resendSeconds,
          onCodeSent: widget.onCodeSent,
          onCodeNotSent: widget.onCodeNotSent,
          onVerified: widget.onVerified,
          onNotVerified: widget.onNotVerified,
          onBack: widget.onBack,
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
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    // Only declared here to pass it as parameter to two things
    final pinCodeTextEditingController = useVerificationPinCode(
      ref: ref,
    );

    final isSendingPinCode = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isSendingPinCode,
      ),
    );

    final isPinCodeSent = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isPinCodeSent,
      ),
    );

    final isVerifyingEmail = ref.watch(
      verificationControllerProvider.select(
        (value) => value.isVerifyingEmail,
      ),
    );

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

    final pinCode = ref.watch(
      verificationControllerProvider.select(
        (value) => value.pinCode,
      ),
    );

    final isLoading = isSendingPinCode || isVerifyingEmail;
    final isSent = !isSendingPinCode && isPinCodeSent;
    final isCodeTimerActive = !isLoading && isCodeResendTimerActive && !isEmailVerified;
    final isPinCodeTried = pinCode.length == AuthConstants.pinCodeLength;
    final isPinCodeDoesNotMatch = isPinCodeTried && !isLoading && !isEmailVerified;
    final canResendCode = !isLoading && !isCodeResendTimerActive && isPinCodeSent && !isEmailVerified;

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: AppDimensions.marginOrPadding16,
      children: [
        // We sent you a 6-digits verification code
        if (isSent)
          VerificationSentTipView(
            isMessageWithCheckSpam: widget.isMessageWithCheckSpam,
          ),

        // Pin code
        if (isSent)
          VerificationPinCodeView(
            pinCodeTextEditingController: pinCodeTextEditingController,
          ),

        // Pin code does not match
        if (isPinCodeDoesNotMatch) const VerificationNotMatchTipView(),

        // Code timer
        if (isCodeTimerActive) const VerificationTimerView(),

        // Resend code text
        // if (canResendCode)
        //   Padding(
        //     padding: EdgeInsetsDirectional.only(
        //       top: isPinCodeDoesNotMatch ? AppDimensions.marginOrPadding06 : AppDimensions.marginOrPadding24,
        //     ),
        //     child: AppTextWidget(
        //       context.localization.resendCode,
        //       textColor: AppColors.blue01,
        //       fontSize: AppDimensions.fontSize14,
        //       fontWeight: FontWeight.w500,
        //       onTap: () async {
        //         final controller = ref.read(
        //           verificationControllerProvider.notifier,
        //         );
        //         await controller.sendCode(
        //           onFailure: (
        //             String message,
        //             DialogTypeEnum dialogTypeEnum,
        //           ) async {
        //             await context.showAlertDialog(
        //               message: message,
        //               dialogTypeEnum: dialogTypeEnum,
        //               onOk: () {
        //                 context.pop();
        //               },
        //             );
        //           },
        //         );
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

        VerificationControlsView(
          pinCodeTextEditingController: pinCodeTextEditingController,
          onBack: widget.onBack,
        ),
      ],
    );
  }
}
