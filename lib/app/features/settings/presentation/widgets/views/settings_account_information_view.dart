import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_date_time_pick_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../auth/core/values/enums/auth_personal_title_enum.dart';
import '../../hooks/settings_bio_hook.dart';
import '../../hooks/settings_first_name_hook.dart';
import '../../hooks/settings_last_name_hook.dart';
import '../../hooks/settings_username_hook.dart';
import '../../providers/settings_controller_provider.dart';

class SettingsAccountInformationView extends HookConsumerWidget {
  const SettingsAccountInformationView({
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

    final firstNameTextEditingController = useSettingsFirstName(
      ref: ref,
      initialText: user?.firstName ?? '',
    );

    final lastNameTextEditingController = useSettingsLastName(
      ref: ref,
      initialText: user?.lastName ?? '',
    );

    final usernameTextEditingController = useSettingsUsername(
      ref: ref,
      initialText: user?.username ?? '',
    );

    final bioTextEditingController = useSettingsBio(
      ref: ref,
      initialText: user?.bio ?? '',
    );

    return AppContainerWidget(
      color: context.theme.scaffoldBackgroundColor,
      borderRadius: AppDimensions.radius08,
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Column(
        children: [
          // Personal title
          AppLabelValueWidget(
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
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // First name
          AppLabelValueWidget(
            label: context.localization.firstName,
            valueWidget: AppTextFieldWidget(
              // textColor: isFirstNameValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
              keyboardType: TextInputType.name,
              textAlign: TextAlign.start,
              textController: firstNameTextEditingController,
              prefixIconData: Icons.short_text_rounded,
              hintText: ' ',
            ),
            isRequired: true,
            // description: isFirstNameEmpty
            //     ? null
            //     : !isFirstNameValid
            //     ? context.localization.invalidFirstName
            //     : null,
            // descriptionColor: context.theme.colorScheme.error,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Last name
          AppLabelValueWidget(
            label: context.localization.lastName,
            valueWidget: AppTextFieldWidget(
              // textColor: isLastNameValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
              keyboardType: TextInputType.name,
              textAlign: TextAlign.start,
              textController: lastNameTextEditingController,
              prefixIconData: Icons.short_text_rounded,
              hintText: ' ',
            ),
            isRequired: true,
            // description: isLastNameEmpty
            //     ? null
            //     : !isLastNameValid
            //         ? context.localization.invalidLastName
            //         : null,
            // descriptionColor: context.theme.colorScheme.error,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Username
          AppLabelValueWidget(
            label: context.localization.username,
            valueWidget: AppTextFieldWidget(
              // textColor: isUsernameValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
              keyboardType: TextInputType.name,
              textAlign: TextAlign.start,
              textController: usernameTextEditingController,
              prefixIconData: MdiIcons.account,
              hintText: ' ',
            ),
            isRequired: true,
            // description: isUsernameEmpty
            //     ? null
            //     : !isUsernameValid
            //         ? context.localization.invalidUsername
            //         : null,
            // descriptionColor: context.theme.colorScheme.error,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Date of birth
          AppLabelValueWidget(
            label: context.localization.dateOfBirth,
            valueWidget: AppDateTimePickWidget(
              // textColor: isDateOfBirthValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
              withTime: false,
              dateTime: user?.dateOfBirth,
              onChange: (dateTime) {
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
                  user: user?.copyWith(
                    dateOfBirth: dateTime,
                  ),
                );
              },
              canClear: false,
            ),
            isRequired: true,
            // description: !isDateOfBirthPicked
            //     ? null
            //     : !isDateOfBirthValid
            //         ? context.localization.mustBe18YearsOld
            //         : null,
            // descriptionColor: context.theme.colorScheme.error,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Bio
          AppLabelValueWidget(
            label: context.localization.bio,
            valueWidget: AppTextFieldWidget(
              // textColor: isBioValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
              maxLength: AppConstants.userBioMaxCharacters,
              minLines: 5,
              maxLines: 5,
              keyboardType: TextInputType.multiline,
              textAlign: TextAlign.start,
              textController: bioTextEditingController,
              prefixIconData: Icons.description_rounded,
              hintText: ' ',
            ),
            // description: !isBioValid ? context.localization.invalidBio : null,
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