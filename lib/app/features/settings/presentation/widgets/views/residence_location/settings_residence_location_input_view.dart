import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../hooks/settings_residence_location_hook.dart';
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

    final isSavingUserResidenceLocation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isEditingResidenceLocation,
      ),
    );

    final isResidenceLocationEmpty = residenceLocationTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.address,
      valueWidget: AppTextFieldWidget(
        text: residenceLocation,
        textController: residenceLocationTextEditingController,
        isEnabled: !isSavingUserResidenceLocation,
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