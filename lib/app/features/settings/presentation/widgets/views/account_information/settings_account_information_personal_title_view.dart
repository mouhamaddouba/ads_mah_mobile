import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../auth/core/values/enums/auth_personal_title_enum.dart';
import '../../../providers/settings_controller_provider.dart';

class SettingsAccountInformationPersonalTitleView extends HookConsumerWidget {
  const SettingsAccountInformationPersonalTitleView({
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

    final isSavingUserAccountInformation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isSavingUserAccountInformation,
      ),
    );

    final isLoading = isSavingUserAccountInformation; // Use this to disable the dropdown menu

    return AppLabelValueWidget(
      label: context.localization.personalTitle,
      valueWidget: AppGenderPickerWidget<AuthPersonalTitleEnum>(
        initialGender: user?.personalTitle,
        genderEnumerations: AuthPersonalTitleEnum.values,
        genderEnumerationsLocalizations: [
          context.localization.mister,
          context.localization.misses,
        ],
        onChanged: (
          value,
        ) {
          final controller = ref.read(
            settingsControllerProvider.notifier,
          );
          final user = ref
              .read(
                settingsControllerProvider,
              )
              .user;
          controller.updateUser(
            user: user?.copyWith(
              personalTitle: value,
            ),
          );
        },
      ),
      isRequired: true,
    );
  }
}