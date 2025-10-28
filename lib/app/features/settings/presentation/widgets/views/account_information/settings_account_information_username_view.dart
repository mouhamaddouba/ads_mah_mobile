import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../auth/core/values/enums/auth_personal_title_enum.dart';
import '../../../hooks/settings_first_name_hook.dart';
import '../../../hooks/settings_username_hook.dart';
import '../../../providers/settings_controller_provider.dart';

class SettingsAccountInformationUsernameView extends HookConsumerWidget {
  const SettingsAccountInformationUsernameView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final username = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.username,
      ),
    );

    final usernameTextEditingController = useSettingsUsername(
      ref: ref,
      initialText: username,
    );

    final isUsernameValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isUsernameValid,
      ),
    );

    final isSavingUserAccountInformation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isSavingUserAccountInformation,
      ),
    );

    final isUsernameEmpty = usernameTextEditingController.text.isEmpty;


    return AppLabelValueWidget(
      label: context.localization.username,
      valueWidget: AppTextFieldWidget(
        text: username,
        textController: usernameTextEditingController,
        isEnabled: !isSavingUserAccountInformation,
        // textColor: isUsernameValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
        keyboardType: TextInputType.name,
        textAlign: TextAlign.start,
        prefixIconData: MdiIcons.account,
        hintText: ' ',
      ),
      isRequired: true,
      description: isUsernameEmpty
          ? null
          : isUsernameValid
              ? null
              : context.localization.invalidUsername,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}
