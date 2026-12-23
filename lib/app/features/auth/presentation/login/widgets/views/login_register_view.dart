import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/routing/login_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_primary_button_widget.dart';
import 'package:flutter/material.dart';

class LoginRegisterView extends StatelessWidget {
  const LoginRegisterView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = context.theme.colorScheme;
    final line = Expanded(child: Divider(color: scheme.onSurface.withValues(alpha: 0.08), thickness: 1));
    return Column(
      children: [
        Row(
          children: [
            line,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                context.localization.dontHaveAnAccountRegister,
                style: TextStyle(fontSize: 13, color: scheme.onSurface.withValues(alpha: 0.5)),
              ),
            ),
            line,
          ],
        ),
        const SizedBox(height: 16),
        AuthPrimaryButtonWidget(
          label: context.localization.createANewAccount,
          tonal: true,
          onPressed: () {
            context.loginToRegister();
          },
        ),
      ],
    );
  }
}
