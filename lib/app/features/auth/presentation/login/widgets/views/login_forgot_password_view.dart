import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/routing/login_routing.dart';
import 'package:flutter/material.dart';

class LoginForgotPasswordView extends StatelessWidget {
  const LoginForgotPasswordView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppPressable(
      onTap: () {
        context.loginToForgotPassword();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        child: Text(
          context.localization.forgotPassword,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: context.theme.colorScheme.primary),
        ),
      ),
    );
  }
}
