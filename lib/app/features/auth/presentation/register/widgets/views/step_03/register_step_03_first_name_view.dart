import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_field_widget.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../hooks/register_first_name_hook.dart';
import '../../../providers/register_controller_provider.dart';

class RegisterStep03FirstNameView extends HookConsumerWidget {
  const RegisterStep03FirstNameView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final firstName = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.firstName,
      ),
    );

    final firstNameTextEditingController = useRegisterFirstName(
      ref: ref,
      initialText: firstName,
    );

    final isFirstNameValid = ref.read(
      registerControllerProvider.select(
        (value) => value.user.isFirstNameValid,
      ),
    );

    final isFirstNameEmpty = firstNameTextEditingController.text.isEmpty;

    return AuthFieldWidget(
      label: context.localization.firstName,
      isRequired: true,
      description: isFirstNameEmpty
          ? null
          : isFirstNameValid
              ? null
              : context.localization.invalidFirstName,
      descriptionColor: context.theme.colorScheme.error,
      text: firstName,
      textController: firstNameTextEditingController,
      keyboardType: TextInputType.name,
      textAlign: TextAlign.start,
      prefixIconData: Icons.short_text_rounded,
      hintText: ' ',
    );
  }
}
