import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/enums/auth_personal_title_enum.dart';
import '../../../hooks/register_first_name_hook.dart';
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

    return AppLabelValueWidget(
      label: context.localization.lastName,
      valueWidget: AppTextFieldWidget(
        text: lastName,
        textController: lastNameTextEditingController,
        keyboardType: TextInputType.name,
        textAlign: TextAlign.start,
        prefixIconData: Icons.short_text_rounded,
        hintText: ' ',
      ),
      isRequired: true,
      description: isLastNameEmpty
          ? null
          : isLastNameValid
              ? null
              : context.localization.invalidLastName,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}
