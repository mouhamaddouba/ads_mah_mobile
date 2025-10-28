import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../auth/core/values/enums/auth_personal_title_enum.dart';
import '../../../../core/values/enums/settings_save_type_enum.dart';
import '../../../hooks/settings_bio_hook.dart';
import '../../../hooks/settings_first_name_hook.dart';
import '../../../providers/settings_controller_provider.dart';

class SettingsEmailSaveView extends ConsumerWidget {
  const SettingsEmailSaveView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final userBeforeUpdate = ref.read(
      settingsControllerProvider.select(
        (value) => value.userBeforeUpdate,
      ),
    );

    final email = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.email,
      ),
    );

    final isEmailValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isEmailValid,
      ),
    );

    final isSavingUserEmail = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isSavingUserEmail,
      ),
    );

    final isLoading = isSavingUserEmail;

    final emailChanged = userBeforeUpdate.email != email;

    final isInputValid = emailChanged && isEmailValid;

    // Loading circle
    if (isLoading) {
      return const Center(
        child: AppProgressWidget(
          size: AppDimensions.circleSize44,
        ),
      );
    }

    // Save button
    return AppButtonWidget(
      text: context.localization.edit,
      disabled: !isInputValid,
      isGradient: false,
      onPressed: () {
        final controller = ref.read(
          settingsControllerProvider.notifier,
        );
        controller.saveUser(
          saveType: SettingsSaveTypeEnum.email,
          onSuccess: () async {},
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {},
        );
      },
    );
  }
}
