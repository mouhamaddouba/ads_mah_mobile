import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/forgot_password_controller_provider.dart';

class ForgotPasswordStep04NavigationView extends ConsumerWidget {
  const ForgotPasswordStep04NavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // Back to login
    return AppButtonWidget(
      text: context.localization.backToLogin,
      isGradient: false,
      onPressed: () {
        final controller = ref.read(
          forgotPasswordControllerProvider.notifier,
        );

        controller.step04Next();
      },
    );
  }
}
