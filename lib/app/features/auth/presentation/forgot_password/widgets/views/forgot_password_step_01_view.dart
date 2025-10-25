import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/forgot_password/hooks/forgot_password_phone_number_or_email_hook.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../providers/auth_phone_number_or_email_title_provider.dart';
import '../../providers/forgot_password_controller_provider.dart';

class ForgotPasswordStep01View extends HookConsumerWidget {
  const ForgotPasswordStep01View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final phoneNumberOrEmailTextEditingController = useForgotPasswordPhoneNumberOrEmail(
      ref: ref,
    );

    final title = ref.read(
      authPhoneNumberOrEmailTitleControllerProvider,
    );

    final isPhoneNumberOrEmailValid = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.isPhoneNumberOrEmailValid,
      ),
    );

    final phoneNumberOrEmail = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.phoneNumberOrEmail,
      ),
    );

    final isSendingPincode = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.isSendingPincode,
      ),
    );

    final isLoading = isSendingPincode;

    final isPhoneNumberOrEmailEmpty = phoneNumberOrEmail.isEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Phone number or email address
        AppLabelValueWidget(
          label: context.localization.email,
          valueWidget: AppTextFieldWidget(
            // textColor: isEmailValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
            isEnabled: !isSendingPincode,
            // textDirection: TextDirection.ltr,
            textController: phoneNumberOrEmailTextEditingController,
            hintText: ' ',
            prefixIconData: MdiIcons.email,
            textAlign: TextAlign.start,
            keyboardType: TextInputType.emailAddress,
          ),
          isRequired: true,
          description: isPhoneNumberOrEmailEmpty
              ? null
              : !isPhoneNumberOrEmailValid
                  ? context.localization.invalidEmail
                  : null,
          descriptionColor: context.theme.colorScheme.error,
        ),

        // Space
        // if (isEmailExists)
        //   const Gap(
        //     AppDimensions.marginOrPadding24,
        //   ),
        //
        // if (isEmailExists)
        //   AppTextWidget(
        //     context.localization.emailAlreadyExists,
        //     textColor: context.theme.colorScheme.error,
        //     fontSize: AppDimensions.fontSize14,
        //     fontWeight: FontWeight.w800,
        //   ),

        // Space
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
              Expanded(
                flex: 1,
                child: AppButtonWidget(
                  text: context.localization.back,
                  textColor: context.theme.colorScheme.onSurface,
                  color: context.theme.colorScheme.surface,
                  isGradient: false,
                  onPressed: () {
                    final controller = ref.read(
                      forgotPasswordControllerProvider.notifier,
                    );

                    controller.step01Back();
                  },
                ),
              ),

              // Next
              Expanded(
                flex: 2,
                child: AppButtonWidget(
                  text: context.localization.next,
                  isGradient: false,
                  disabled: !isPhoneNumberOrEmailValid,
                  onPressed: () {
                    final controller = ref.read(
                      forgotPasswordControllerProvider.notifier,
                    );

                    controller.step01Next();
                  },
                ),
              ),
            ],
          ),
      ],
    );
  }
}