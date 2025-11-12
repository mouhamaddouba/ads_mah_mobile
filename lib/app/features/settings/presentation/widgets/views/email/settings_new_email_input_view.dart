import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../hooks/settings_new_email_hook.dart';
import '../../../providers/settings_controller_provider.dart';

class SettingsNewEmailInputView extends HookConsumerWidget {
  const SettingsNewEmailInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final newEmail = ref.watch(
      settingsControllerProvider.select(
        (value) => value.newEmail,
      ),
    );

    final emailTextEditingController = useSettingsNewEmail(
      ref: ref,
      initialText: newEmail,
    );

    final isNewEmailValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.isNewEmailValid,
      ),
    );

    final isSavingUserEmail = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isEditingEmail,
      ),
    );

    final isEmailEmpty = emailTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.newEmail,
      valueWidget: AppTextFieldWidget(
        text: newEmail,
        textController: emailTextEditingController,
        isEnabled: !isSavingUserEmail,
        hintText: ' ',
        prefixIconData: MdiIcons.email,
        textAlign: TextAlign.start,
        keyboardType: TextInputType.emailAddress,
      ),
      isRequired: true,
      description: isEmailEmpty
          ? null
          : isNewEmailValid
              ? null
              : context.localization.invalidEmail,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}