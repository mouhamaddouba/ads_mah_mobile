import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'reset_password_confirmation_code_field_view.dart';
import 'reset_password_fields_view.dart';
import 'reset_password_submit_view.dart';

class ResetPasswordContainerView extends StatelessWidget {
  const ResetPasswordContainerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppContainerWidget(
      color: context.theme.scaffoldBackgroundColor,
      borderRadius: AppDimensions.radius08,
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          AppTextWidget(
            context.localization.resetPassword,
            textColor: context.theme.colorScheme.primary,
            fontSize: AppDimensions.fontSize20,
            fontWeight: FontWeight.w500,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Confirmation code
          const ResetPasswordConfirmationCodeFieldView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Reset password Fields
          const ResetPasswordFieldsView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Submit view
          const Center(
            child: ResetPasswordSubmitView(),
          ),
        ],
      ),
    );
  }
}
