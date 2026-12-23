import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:ads_mah_mobile/app/core/network/mock/app_mock_config.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_logo_widget.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_texts.dart';
import 'package:flutter/material.dart';

import 'widgets/views/login_demo_account_view.dart';
import 'widgets/views/login_email_field_view.dart';
import 'widgets/views/login_forgot_password_view.dart';
import 'widgets/views/login_password_field_view.dart';
import 'widgets/views/login_register_view.dart';
import 'widgets/views/login_submit_view.dart';

/// Login: an editorial page, calm and left to breathe. Everything settles in one after the other.
class LoginContent extends StatelessWidget {
  const LoginContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final texts = AuthTexts.of(context);
    var i = 0;
    Widget settle(Widget child) => AppSettleIn(index: i++, child: child);

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
      children: [
        // Logo
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(top: 4),
            child: const AuthLogoWidget(size: 72),
          ),
        ),

        const SizedBox(height: 6),

        // Heading
        settle(
          Text(
            texts.welcomeBack,
            style: TextStyle(fontSize: 32, height: 1.2, fontWeight: FontWeight.w800, color: scheme.onSurface),
          ),
        ),
        const SizedBox(height: 8),
        settle(
          Text(
            texts.loginSubtitle,
            style: TextStyle(fontSize: 15, height: 1.6, color: scheme.onSurface.withValues(alpha: 0.58)),
          ),
        ),

        const SizedBox(height: 26),

        // Demo account (mock backend only)
        if (AppMockConfig.useMockApi) ...[
          settle(const LoginDemoAccountView()),
          const SizedBox(height: 22),
        ],

        // Fields
        settle(const LoginEmailFieldView()),
        const SizedBox(height: 16),
        settle(const LoginPasswordFieldView()),
        const SizedBox(height: 4),
        settle(
          const Align(
            alignment: AlignmentDirectional.centerEnd,
            child: LoginForgotPasswordView(),
          ),
        ),

        const SizedBox(height: 18),

        // Submit
        settle(const LoginSubmitView()),

        const SizedBox(height: 28),

        // Register
        settle(const LoginRegisterView()),
      ],
    );
  }
}
