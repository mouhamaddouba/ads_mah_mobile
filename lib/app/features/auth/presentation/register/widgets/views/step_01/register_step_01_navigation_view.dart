import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_primary_button_widget.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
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
    return AuthPrimaryButtonWidget(
      label: context.localization.next,
      onPressed: () {
        final controller = ref.read(
          registerControllerProvider.notifier,
        );
        controller.step01Next();
      },
      disabled: !isEmailValid,
    );
  }
}
