import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_primary_button_widget.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/confirm_account/providers/confirm_account_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/confirm_account/routing/confirm_account_routing.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ConfirmAccountSubmitView extends ConsumerWidget {
  const ConfirmAccountSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEmailConfirmed = ref.watch(
      confirmAccountControllerProvider.select(
        (value) => value.isEmailConfirmed,
      ),
    );

    final isPhoneNumberConfirmed = ref.watch(
      confirmAccountControllerProvider.select(
        (value) => value.isPhoneNumberConfirmed,
      ),
    );

    return AuthPrimaryButtonWidget(
      label: context.localization.next,
      onPressed: () {
        final state = ref.read(
          confirmAccountControllerProvider,
        );

        context.toLogin(
          phoneNumber: state.phoneNumber,
          email: state.email,
          password: state.password,
        );
      },
      disabled: (!isEmailConfirmed && !isPhoneNumberConfirmed),
    );
  }
}
