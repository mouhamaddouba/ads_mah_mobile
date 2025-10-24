import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/int_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_purpose_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/verification/widgets/views/verification_view.dart';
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
import '../../hooks/forgot_password_pincode_hook.dart';
import '../../providers/forgot_password_controller_provider.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';

class ForgotPasswordStep02View extends HookConsumerWidget {
  const ForgotPasswordStep02View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final pincodeTextEditingController = useForgotPasswordPincode(
    //   ref: ref,
    // );

    final state = ref.read(
      forgotPasswordControllerProvider,
    );

    // final isEmailConfirmed = ref.watch(
    //   forgotPasswordControllerProvider.select(
    //     (value) => value.isEmailConfirmed,
    //   ),
    // );
    //
    // final isConfirmingEmail = ref.watch(
    //   forgotPasswordControllerProvider.select(
    //     (value) => value.isConfirmingEmail,
    //   ),
    // );
    //
    // final isSendingPincode = ref.watch(
    //   forgotPasswordControllerProvider.select(
    //     (value) => value.isSendingPincode,
    //   ),
    // );
    //
    // final pincode = ref.watch(
    //   forgotPasswordControllerProvider.select(
    //     (value) => value.pincode,
    //   ),
    // );
    //
    // final isCodeResendTimerGoing = ref.watch(
    //   forgotPasswordControllerProvider.select(
    //     (value) => value.isCodeResendTimerActive,
    //   ),
    // );
    //
    // final remainingCodeResendTimerSeconds = ref.watch(
    //   forgotPasswordControllerProvider.select(
    //     (value) => value.remainingCodeResendTimerSeconds,
    //   ),
    // );

    // final isPincodeTried = pincode.length == AuthLengths.pincodeLength;
    // final isLoading = isSendingPincode || isConfirmingEmail;
    // final pincodeDoesNotMatch = isPincodeTried && !isLoading && !isEmailConfirmed;
    // final canInputInPincode = isEmailConfirmed || !isCodeResendTimerGoing;
    // final mustShowTimer = !isLoading && isCodeResendTimerGoing && !isEmailConfirmed;
    // final canResendCode = !isLoading && !isCodeResendTimerGoing && !isEmailConfirmed;

    return Column(
      children: [
        // Pincode verification
        VerificationView(
          email: state.phoneNumberOrEmail,
          purpose: AuthOneTimePasswordPurposeEnum.resetPassword,
          onVerified: (
            String pincode,
          ) {
            final controller = ref.read(
              forgotPasswordControllerProvider.notifier,
            );
            controller.updatePincode(
              pincode: pincode,
            );
            controller.step02Next();
          },
          onBack: () {
            final controller = ref.read(
              forgotPasswordControllerProvider.notifier,
            );
            controller.step02Back();
          },
        ),

        // // We sent you a 6-digits verification code
        // AppTextWidget(
        //   textAlign: TextAlign.center,
        //   '${context.localization.weSentASixDigitCodeToYourEmail}, ${context.localization.pleaseCheckSpam}',
        //   fontSize: AppDimensions.fontSize14,
        //   fontWeight: FontWeight.w800,
        //   textColor: AppColors.yellow01,
        // ),
        //
        // // Space
        // const Gap(
        //   AppDimensions.marginOrPadding24,
        // ),
        //
        // // Pincode
        // // AppLabelValueWidget(
        // //   valueWidget:
        // AppPincodeWidget(
        //   controller: pincodeTextEditingController,
        //   textDirection: TextDirection.ltr,
        //   enabled: !canInputInPincode,
        //   length: AuthLengths.pincodeLength,
        //   onCompleted: (value) {
        //     final controller = ref.read(
        //       forgotPasswordControllerProvider.notifier,
        //     );
        //
        //     controller.step02Next();
        //   },
        // ),
        // // isRequired: true,
        // // label: context.localization.pincode,
        // // ),
        //
        // // Space
        // if (pincodeDoesNotMatch)
        //   const Gap(
        //     AppDimensions.marginOrPadding24,
        //   ),
        //
        // // Pincode does not match
        // if (pincodeDoesNotMatch)
        //   AppTextWidget(
        //     context.localization.pincodeDoesNotMatch,
        //     textAlign: TextAlign.center,
        //     textColor: context.theme.colorScheme.error,
        //     fontSize: AppDimensions.fontSize14,
        //     fontWeight: FontWeight.w800,
        //   ),
        //
        // // Space
        // if (mustShowTimer)
        //   const Gap(
        //     AppDimensions.marginOrPadding24,
        //   ),
        //
        // // Code valid for + resend timer
        // if (mustShowTimer)
        //   AppTextWidget(
        //     '${context.localization.pincodeIsValidFor} ${remainingCodeResendTimerSeconds.formatSecondsToMinutesAndSeconds}',
        //     textAlign: TextAlign.center,
        //     fontSize: AppDimensions.fontSize14,
        //     fontWeight: FontWeight.w800,
        //     textColor: context.theme.textTheme.bodySmall!.color,
        //   ),
        //
        // // Resend code text
        // // if (canResendCode)
        // //   Padding(
        // //     padding: EdgeInsetsDirectional.only(
        // //       top: pincodeDoesNotMatch ? AppDimensions.marginOrPadding06 : AppDimensions.marginOrPadding24,
        // //     ),
        // //     child: AppTextWidget(
        // //       context.localization.resendCode,
        // //       textColor: AppColors.blue01,
        // //       fontSize: AppDimensions.fontSize14,
        // //       fontWeight: FontWeight.w500,
        // //       onTap: () {
        // //
        // //       },
        // //     ),
        // //   ),
        //
        // // Code confirmed
        // // AppTextWidget(
        // //   isEmailConfirmed ? context.localization.confirmed : context.localization.notConfirmed,
        // //   textColor: isEmailConfirmed ? AppColors.green02 : AppColors.red01,
        // //   fontSize: AppDimensions.fontSize14,
        // //   fontWeight: FontWeight.w500,
        // // ),
        //
        // const Gap(
        //   AppDimensions.marginOrPadding24,
        // ),
        //
        // // Loading circle
        // if (isLoading)
        //   AppProgressWidget(
        //     color: context.theme.colorScheme.primary,
        //     size: AppDimensions.circleSize44,
        //   ),
        //
        // // Step navigation
        // if (!isLoading)
        //   Row(
        //     spacing: AppDimensions.marginOrPadding10,
        //     children: [
        //       // Back
        //       if (!isCodeResendTimerGoing)
        //         Expanded(
        //           flex: 1,
        //           child: AppButtonWidget(
        //             text: context.localization.back,
        //             textColor: context.theme.colorScheme.onSurface,
        //             color: context.theme.colorScheme.surface,
        //             isGradient: false,
        //             onPressed: () {
        //               final controller = ref.read(
        //                 forgotPasswordControllerProvider.notifier,
        //               );
        //
        //               controller.step02Back();
        //             },
        //           ),
        //         ),
        //
        //       // Resend code
        //       if (canResendCode)
        //         Expanded(
        //           flex: 2,
        //           child: AppButtonWidget(
        //             text: context.localization.resendCode,
        //             isGradient: false,
        //             onPressed: () {
        //               final controller = ref.read(
        //                 forgotPasswordControllerProvider.notifier,
        //               );
        //
        //               controller.sendCode(
        //                 seconds: AppConstants.resendCodeExpirationSeconds,
        //                 onFailure: (
        //                   String message,
        //                   DialogTypeEnum dialogTypeEnum,
        //                 ) async {},
        //               );
        //
        //               pincodeTextEditingController.clear();
        //             },
        //           ),
        //         ),
        //     ],
        //   ),
      ],
    );
  }
}