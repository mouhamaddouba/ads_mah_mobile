import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/enums/auth_personal_title_enum.dart';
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

    return AppLabelValueWidget(
      label: context.localization.firstName,
      valueWidget: AppTextFieldWidget(
        text: firstName,
        textController: firstNameTextEditingController,
        keyboardType: TextInputType.name,
        textAlign: TextAlign.start,
        prefixIconData: Icons.short_text_rounded,
        hintText: ' ',
      ),
      isRequired: true,
      description: isFirstNameEmpty
          ? null
          : isFirstNameValid
              ? null
              : context.localization.invalidFirstName,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}
