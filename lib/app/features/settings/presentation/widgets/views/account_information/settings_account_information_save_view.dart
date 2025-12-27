import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/datetime_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/settings_type_enum.dart';
import '../../../providers/settings_controller_provider.dart';

class SettingsAccountInformationSaveView extends HookConsumerWidget {
  const SettingsAccountInformationSaveView({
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

    final personalTitle = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.personalTitle,
      ),
    );

    final firstName = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.firstName,
      ),
    );

    final isFirstNameValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isFirstNameValid,
      ),
    );

    final lastName = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.lastName,
      ),
    );

    final isLastNameValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isLastNameValid,
      ),
    );

    final username = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.username,
      ),
    );

    final isUsernameValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isUsernameValid,
      ),
    );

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

    final bio = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user.bio,
      ),
    );

    final isBioValid = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isBioValid,
      ),
    );

    final personalTitleChanged = userBeforeUpdate.personalTitle != personalTitle;
    final firstNameChanged = userBeforeUpdate.firstName != firstName;
    final lastNameChanged = userBeforeUpdate.lastName != lastName;
    final usernameChanged = userBeforeUpdate.username != username;
    final dateOfBirthChanged = !userBeforeUpdate.dateOfBirth!.isEqual(
      dateOfBirth!,
    );
    final bioChanged = userBeforeUpdate.bio != bio;

    final userDataChanged = personalTitleChanged ||
        firstNameChanged ||
        lastNameChanged ||
        usernameChanged ||
        dateOfBirthChanged ||
        bioChanged;

    final isEditingAccountInformation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isEditingAccountInformation,
      ),
    );

    final isLoading = isEditingAccountInformation;

    final isDoingOperation = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isDoingOperation,
      ),
    );

    final isInputValid = userDataChanged &&
        isFirstNameValid &&
        isLastNameValid &&
        isUsernameValid &&
        isDateOfBirthValid &&
        isBioValid;
    final isAllowedToEdit = isInputValid && !isDoingOperation;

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
      disabled: !isAllowedToEdit,
      isGradient: false,
      onPressed: () {
        final controller = ref.read(
          settingsControllerProvider.notifier,
        );
        controller.editSettings(
          settingsType: SettingsTypeEnum.accountInformation,
          onSuccess: (
            String message,
          ) async {
            context.showToast(
              message,
            );
          },
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
                message: message,
                dialogTypeEnum: dialogTypeEnum,
                onOk: () {
                  context.pop();
                });
          },
        );
      },
    );
  }
}