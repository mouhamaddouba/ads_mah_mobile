import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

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

    final isLastNameValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isLastNameValid,
      ),
    );

    final isSavingUserAccountInformation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isSavingUserAccountInformation,
      ),
    );

    final isLastNameEmpty = lastNameTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.lastName,
      valueWidget: AppTextFieldWidget(
        text: lastName,
        textController: lastNameTextEditingController,
        isEnabled: !isSavingUserAccountInformation,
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
