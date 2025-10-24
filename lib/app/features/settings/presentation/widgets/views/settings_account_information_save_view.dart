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

import '../../../../auth/core/values/enums/auth_personal_title_enum.dart';
import '../../hooks/settings_bio_hook.dart';
import '../../hooks/settings_first_name_hook.dart';
import '../../providers/settings_controller_provider.dart';

class SettingsAccountInformationSaveView extends ConsumerWidget {
  const SettingsAccountInformationSaveView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final oldUser = ref
        .read(
          settingsControllerProvider,
        )
        .user;

    final user = ref
        .watch(
          settingsControllerProvider,
        )
        .user;

    final isUserChanged = user != oldUser;

    final isSavingUser = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isSavingUser,
      ),
    );

    final firstName = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user?.firstName,
      ),
    );

    final isFirstNameValid = firstName == null
        ? false
        : AppValidationUtils.isFirstNameValid(
            firstName: firstName,
          );

    final lastName = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user?.lastName,
      ),
    );

    final isLastNameValid = lastName == null
        ? false
        : AppValidationUtils.isLastNameValid(
            lastName: lastName,
          );

    final username = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user?.username,
      ),
    );

    final isUsernameValid = username == null
        ? false
        : AppValidationUtils.isUsernameValid(
            username: username,
          );

    final dateOfBirth = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user?.dateOfBirth,
      ),
    );

    final isDateOfBirthValid = dateOfBirth == null
        ? false
        : AppValidationUtils.isDateOfBirthValid(
            dateOfBirth: dateOfBirth,
          );

    final bio = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user?.bio,
      ),
    );

    final isBioValid = bio == null
        ? false
        : AppValidationUtils.isBioValid(
            bio: bio,
          );

    final isLoading = isSavingUser;

    final isInputValid =
        // isUserChanged &&
        isFirstNameValid && isLastNameValid && isUsernameValid && isDateOfBirthValid && isBioValid;

    return isLoading
        // Loading circle
        ? const Center(
            child: AppProgressWidget(
              size: AppDimensions.circleSize44,
            ),
          )
        // Save button
        : AppButtonWidget(
            text: context.localization.edit,
            disabled: !isInputValid,
            isGradient: false,
            onPressed: () {
              final controller = ref.read(
                settingsControllerProvider.notifier,
              );
              controller.saveUser(
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  final controller = ref.read(
                    settingsControllerProvider.notifier,
                  );
                  controller.saveUser(
                    onFailure: (
                      String message,
                      DialogTypeEnum dialogTypeEnum,
                    ) async {},
                  );
                },
              );
            },
          );
  }
}