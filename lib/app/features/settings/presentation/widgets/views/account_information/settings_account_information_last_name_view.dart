import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../auth/core/values/enums/auth_personal_title_enum.dart';
import '../../../hooks/settings_first_name_hook.dart';
import '../../../hooks/settings_last_name_hook.dart';
import '../../../providers/settings_controller_provider.dart';

class SettingsAccountInformationLastNameView extends HookConsumerWidget {
  const SettingsAccountInformationLastNameView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final lastName = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.lastName,
      ),
    );

    final lastNameTextEditingController = useSettingsLastName(
      ref: ref,
      initialText: lastName,
    );

    useEffect(
      () {
        if (lastNameTextEditingController.text != lastName) {
          lastNameTextEditingController.text = lastName;
        }
        return;
      },
      [lastName],
    );

    final isLastNameValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isLastNameValid,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.lastName,
      valueWidget: AppTextFieldWidget(
        // textColor: isLastNameValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
        keyboardType: TextInputType.name,
        textAlign: TextAlign.start,
        textController: lastNameTextEditingController,
        prefixIconData: Icons.short_text_rounded,
        hintText: ' ',
      ),
      isRequired: true,
      description: lastNameTextEditingController.text.isEmpty
          ? null
          : !isLastNameValid
              ? context.localization.invalidLastName
              : null,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}