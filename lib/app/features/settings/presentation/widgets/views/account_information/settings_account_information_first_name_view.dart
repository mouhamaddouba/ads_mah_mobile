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
import '../../../providers/settings_controller_provider.dart';

class SettingsAccountInformationFirstNameView extends HookConsumerWidget {
  const SettingsAccountInformationFirstNameView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final firstName = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.firstName,
      ),
    );

    final firstNameTextEditingController = useSettingsFirstName(
      ref: ref,
      initialText: firstName,
    );

    useEffect(
      () {
        if (firstName != firstNameTextEditingController.text) {
          firstNameTextEditingController.text = firstName;
        }
        return;
      },
      [
        firstName,
      ],
    );

    final isFirstNameValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isFirstNameValid,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.firstName,
      valueWidget: AppTextFieldWidget(
        // textColor: isFirstNameValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
        keyboardType: TextInputType.name,
        textAlign: TextAlign.start,
        textController: firstNameTextEditingController,
        prefixIconData: Icons.short_text_rounded,
        hintText: ' ',
      ),
      isRequired: true,
      description: firstNameTextEditingController.text.isEmpty
          ? null
          : !isFirstNameValid
              ? context.localization.invalidFirstName
              : null,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}
