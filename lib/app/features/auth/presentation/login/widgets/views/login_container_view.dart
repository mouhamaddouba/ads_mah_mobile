import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'login_fields_view.dart';
import 'login_forgot_password_view.dart';
import 'login_submit_view.dart';

class LoginContainerView extends StatelessWidget {
  const LoginContainerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppContainerWidget(
      color: context.theme.scaffoldBackgroundColor,
      borderRadius: AppDimensions.radius08,
      padding: EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Title
          Align(
            alignment: AlignmentDirectional.topStart,
            child: AppTextWidget(
              context.localization.login,
              textColor: context.theme.colorScheme.primary,
              fontSize: AppDimensions.fontSize20,
              fontWeight: FontWeight.w500,
            ),
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Fields
          const LoginFieldsView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding08,
          ),

          // Forgot password
          const LoginForgotPasswordView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Submit view
          const Center(
            child: LoginSubmitView(),
          ),
        ],
      ),
    );
  }
}
