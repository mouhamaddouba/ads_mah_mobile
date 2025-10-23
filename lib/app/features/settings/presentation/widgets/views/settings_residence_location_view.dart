import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/settings/presentation/hooks/settings_residence_location_hook.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_date_time_pick_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../auth/core/values/enums/auth_personal_title_enum.dart';
import '../../providers/settings_controller_provider.dart';

class SettingsResidenceLocationView extends HookConsumerWidget {
  const SettingsResidenceLocationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final user = ref
        .read(
          settingsControllerProvider,
        )
        .user;

    final residenceLocationTextEditingController = useSettingsResidenceLocation(
      ref: ref,
      initialText: user?.residenceLocation ?? '',
    );

    return AppContainerWidget(
      color: context.theme.scaffoldBackgroundColor,
      borderRadius: AppDimensions.radius08,
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Column(
        children: [
          // Residence location
          AppLabelValueWidget(
            label: context.localization.locationOfResidence,

            valueWidget: AppTextFieldWidget(
              // textColor: isResidenceLocationValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
              keyboardType: TextInputType.name,
              textAlign: TextAlign.start,
              textController: residenceLocationTextEditingController,
              prefixIconData: Icons.location_on_rounded,
              hintText: ' ',
            ),
            // description: isResidenceLocationEmpty
            //     ? null
            //     : !isResidenceLocationValid
            //     ? context.localization.invalidResidenceLocation
            //     : null,
            // descriptionColor: context.theme.colorScheme.error,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Save
          AppButtonWidget(
            text: context.localization.save,
            // disabled: !inputIsValid,
            isGradient: false,
            onPressed: () {
              final controller = ref.read(
                settingsControllerProvider.notifier,
              );

              // controller.step03Next();
            },
          ),
        ],
      ),
    );
  }
}