import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/widgets/views/register_steps_container_view.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_logo_widget.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_texts.dart';
import 'package:flutter/material.dart';

import 'widgets/views/register_step_order_and_description_view.dart';

/// Sign up, one calm step at a time.
class RegisterContent extends StatelessWidget {
  const RegisterContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = context.theme.colorScheme;
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
      children: [
        const Align(
          alignment: AlignmentDirectional.centerStart,
          child: AuthLogoWidget(size: 64),
        ),
        const SizedBox(height: 4),
        AppSettleIn(
          child: Text(
            AuthTexts.of(context).registerTitle,
            style: TextStyle(fontSize: 30, height: 1.2, fontWeight: FontWeight.w800, color: scheme.onSurface),
          ),
        ),
        const SizedBox(height: 20),
        const AppSettleIn(index: 1, child: RegisterStepDescriptionView()),
        const SizedBox(height: 28),
        const AppSettleIn(index: 2, child: RegisterStepsContainerView()),
      ],
    );
  }
}
