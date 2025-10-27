import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/enums/auth_personal_title_enum.dart';
import '../../../hooks/register_first_name_hook.dart';
import '../../../hooks/register_residence_location_hook.dart';
import '../../../providers/register_controller_provider.dart';

class RegisterStep04ResidenceLocationView extends HookConsumerWidget {
  const RegisterStep04ResidenceLocationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final residenceLocation = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.residenceLocation,
      ),
    );

    final residenceLocationTextEditingController = useRegisterResidenceLocation(
      ref: ref,
      initialText: residenceLocation,
    );

    final isResidenceLocationValid = ref.read(
      registerControllerProvider.select(
        (value) => value.user.isResidenceLocationValid,
      ),
    );

    final isResidenceLocationEmpty = residenceLocationTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.locationOfResidence,
      valueWidget: AppTextFieldWidget(
        text: residenceLocation,
        textController: residenceLocationTextEditingController,
        keyboardType: TextInputType.name,
        textAlign: TextAlign.start,
        prefixIconData: Icons.short_text_rounded,
        hintText: ' ',
      ),
      isRequired: true,
      description: isResidenceLocationEmpty
          ? null
          : isResidenceLocationValid
              ? null
              : context.localization.invalidResidenceLocation,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}
