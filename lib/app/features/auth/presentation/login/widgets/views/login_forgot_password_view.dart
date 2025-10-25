import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/routing/login_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class LoginForgotPasswordView extends StatelessWidget {
  const LoginForgotPasswordView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppTextWidget(
      context.localization.forgotPassword,
      textColor: context.theme.colorScheme.primary,
      fontWeight: FontWeight.w500,
      fontSize: AppDimensions.fontSize12,
      isFlexible: true,
      onTap: () {
        context.loginToForgotPassword();
      },
    );
  }
}