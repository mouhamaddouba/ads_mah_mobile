import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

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

    final isFirstNameValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isFirstNameValid,
      ),
    );

    final isSavingUserAccountInformation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isSavingUserAccountInformation,
      ),
    );

    final isFirstNameEmpty = firstNameTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.firstName,
      valueWidget: AppTextFieldWidget(
        text: firstName,
        textController: firstNameTextEditingController,
        isEnabled: !isSavingUserAccountInformation,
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
