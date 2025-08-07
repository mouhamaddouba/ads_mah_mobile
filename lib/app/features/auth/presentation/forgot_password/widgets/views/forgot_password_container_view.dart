import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'forgot_password_phone_number_or_email_field_view.dart';
import 'forgot_password_submit_view.dart';

class ForgotPasswordContainerView extends ConsumerWidget {
  const ForgotPasswordContainerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppContainerWidget(
      color: context.theme.scaffoldBackgroundColor,
      borderRadius: AppDimensions.radius08,
      padding: EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          AppTextWidget(
            context.localization.forgotPassword,
            textColor: context.theme.colorScheme.primary,
            fontSize: AppDimensions.fontSize20,
            fontWeight: FontWeight.w500,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Phone number or email
          const ForgotPasswordPhoneNumberOrEmailFieldView(),

          // space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Submit view
          const Center(
            child: ForgotPasswordSubmitView(),
          ),
        ],
      ),
    );
  }
}
