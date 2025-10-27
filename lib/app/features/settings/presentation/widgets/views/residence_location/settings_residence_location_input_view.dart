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
import '../../../hooks/settings_residence_location_hook.dart';
import '../../../hooks/settings_username_hook.dart';
import '../../../providers/settings_controller_provider.dart';

class SettingsResidenceLocationInputView extends HookConsumerWidget {
  const SettingsResidenceLocationInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final residenceLocation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.residenceLocation,
      ),
    );

    final residenceLocationTextEditingController = useSettingsResidenceLocation(
      ref: ref,
      initialText: residenceLocation,
    );

    final isResidenceLocationValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isResidenceLocationValid,
      ),
    );

    final isSavingUserResidenceLocation = ref.read(
      settingsControllerProvider.select(
        (value) => value.isSavingUserResidenceLocation,
      ),
    );

      final isResidenceLocationEmpty = residenceLocationTextEditingController.text.isEmpty;


    return AppLabelValueWidget(
      label: context.localization.locationOfResidence,
      valueWidget: AppTextFieldWidget(
        text: residenceLocation,
        textController: residenceLocationTextEditingController,
        isEnabled: !isSavingUserResidenceLocation,
        // textColor: isResidenceLocationValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
        keyboardType: TextInputType.name,
        textAlign: TextAlign.start,
        prefixIconData: Icons.location_on_rounded,
        hintText: ' ',
      ),
      description: isResidenceLocationEmpty
          ? null
          : isResidenceLocationValid
              ? null
              : context.localization.invalidResidenceLocation,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}
