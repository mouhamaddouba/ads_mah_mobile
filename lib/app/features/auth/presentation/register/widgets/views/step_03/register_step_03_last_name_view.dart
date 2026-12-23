import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_field_widget.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../hooks/register_last_name_hook.dart';
import '../../../providers/register_controller_provider.dart';

class RegisterStep03LastNameView extends HookConsumerWidget {
  const RegisterStep03LastNameView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final lastName = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.lastName,
      ),
    );

    final lastNameTextEditingController = useRegisterLastName(
      ref: ref,
      initialText: lastName,
    );

    final isLastNameValid = ref.read(
      registerControllerProvider.select(
        (value) => value.user.isLastNameValid,
      ),
    );

    final isLastNameEmpty = lastNameTextEditingController.text.isEmpty;

    return AuthFieldWidget(
      label: context.localization.lastName,
      isRequired: true,
      description: isLastNameEmpty
          ? null
          : isLastNameValid
              ? null
              : context.localization.invalidLastName,
      descriptionColor: context.theme.colorScheme.error,
      text: lastName,
      textController: lastNameTextEditingController,
      keyboardType: TextInputType.name,
      textAlign: TextAlign.start,
      prefixIconData: Icons.short_text_rounded,
      hintText: ' ',
    );
  }
}
