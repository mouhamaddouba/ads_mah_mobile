import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../auth/core/values/constants/auth_constants.dart';
import '../../../../../auth/core/values/enums/auth_personal_title_enum.dart';
import '../../../hooks/settings_bio_hook.dart';
import '../../../hooks/settings_first_name_hook.dart';
import '../../../providers/settings_controller_provider.dart';

class SettingsAccountInformationBioView extends HookConsumerWidget {
  const SettingsAccountInformationBioView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final bio = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.bio,
      ),
    );

    final bioTextEditingController = useSettingsBio(
      ref: ref,
      initialText: bio,
    );

    final isBioValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isBioValid,
      ),
    );

    final isSavingUserAccountInformation = ref.read(
      settingsControllerProvider.select(
        (value) => value.isSavingUserAccountInformation,
      ),
    );

    final isBioEmpty = bioTextEditingController.text.isEmpty;


    return AppLabelValueWidget(
      label: context.localization.bio,
      valueWidget: AppTextFieldWidget(
        text: bio,
        textController: bioTextEditingController,
        isEnabled: !isSavingUserAccountInformation,
        // textColor: isBioValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
        maxLength: AuthConstants.userBioMaxCharacters,
        minLines: 5,
        maxLines: 5,
        keyboardType: TextInputType.multiline,
        textAlign: TextAlign.start,
        prefixIconData: Icons.description_rounded,
        hintText: ' ',
      ),
      description: isBioEmpty
          ? null
          : isBioValid
              ? null
              : context.localization.invalidBio,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}
