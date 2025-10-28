import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_date_time_pick_widget.dart';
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

class SettingsAccountInformationDateOfBirthView extends HookConsumerWidget {
  const SettingsAccountInformationDateOfBirthView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final dateOfBirth = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.dateOfBirth,
      ),
    );

    final isDateOfBirthValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isDateOfBirthValid,
      ),
    );

    final isSavingUserAccountInformation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isSavingUserAccountInformation,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.dateOfBirth,
      valueWidget: AppDateTimePickWidget(
        isEnabled: !isSavingUserAccountInformation,
        // textColor: isDateOfBirthValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
        withTime: false,
        dateTime: dateOfBirth,
        onChange: (
          DateTime? dateTime,
        ) {
          if (dateTime == null) {
            return;
          }

          final controller = ref.read(
            settingsControllerProvider.notifier,
          );
          final user = ref
              .read(
                settingsControllerProvider,
              )
              .user;
          controller.updateUser(
            user: user.copyWith(
              dateOfBirth: dateTime,
            ),
          );
        },
        canClear: false,
      ),
      isRequired: true,
      description:
          // !isDateOfBirthPicked
          //     ? null
          //     :
          !isDateOfBirthValid ? context.localization.mustBe18YearsOld : null,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}
