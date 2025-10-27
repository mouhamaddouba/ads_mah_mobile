import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/register_controller_provider.dart';

class RegisterStep01NavigationView extends ConsumerWidget {
  const RegisterStep01NavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEmailValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.isEmailValid,
      ),
    );

    // Next
    return AppButtonWidget(
      text: context.localization.next,
      isGradient: false,
      disabled: !isEmailValid,
      onPressed: () {
        final controller = ref.read(
          registerControllerProvider.notifier,
        );
        controller.step01Next();
      },
    );
  }
}
