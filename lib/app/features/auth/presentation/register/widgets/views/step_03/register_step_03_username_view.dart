import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_field_widget.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../hooks/register_username_hook.dart';
import '../../../providers/register_controller_provider.dart';

class RegisterStep03UsernameView extends HookConsumerWidget {
  const RegisterStep03UsernameView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final username = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.username,
      ),
    );

    final usernameTextEditingController = useRegisterUsername(
      ref: ref,
      initialText: username,
    );

    final isUsernameValid = ref.read(
      registerControllerProvider.select(
        (value) => value.user.isUsernameValid,
      ),
    );

    final isUsernameEmpty = usernameTextEditingController.text.isEmpty;

    return AuthFieldWidget(
      label: context.localization.username,
      isRequired: true,
      description: isUsernameEmpty
          ? null
          : isUsernameValid
              ? null
              : context.localization.invalidUsername,
      descriptionColor: context.theme.colorScheme.error,
      text: username,
      textController: usernameTextEditingController,
      keyboardType: TextInputType.name,
      textAlign: TextAlign.start,
      prefixIconData: Icons.person,
      hintText: ' ',
    );
  }
}
