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
import 'package:ads_mah_mobile/app/global_widgets/app_pin_code_widget.dart';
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

import '../../core/values/constants/auth_constants.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';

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
    // Only declared here to pass it as parameter
    final pinCodeTextEditingController = useVerificationPinCode(
      ref: ref,
    );

    return Column(
      children: [
        // We sent you a 6-digits verification code
        VerificationSentTipView(
          isMessageWithCheckSpam: widget.isMessageWithCheckSpam,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Pin code
        VerificationPinCodeView(
          pinCodeTextEditingController: pinCodeTextEditingController,
        ),

        // Pin code does not match
        const VerificationNotMatchTipView(),

        // Code timer
        const VerificationTimerView(),

        // Resend code text
        // if (canResendCode)
        //   Padding(
        //     padding: EdgeInsetsDirectional.only(
        //       top: pinCodeDoesNotMatch ? AppDimensions.marginOrPadding06 : AppDimensions.marginOrPadding24,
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

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        VerificationControlsView(
          pinCodeTextEditingController: pinCodeTextEditingController,
        ),
      ],
    );
  }
}
