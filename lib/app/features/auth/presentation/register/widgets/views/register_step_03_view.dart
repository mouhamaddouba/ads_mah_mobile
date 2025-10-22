import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_personal_title_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/hooks/register_last_name_hook.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_choose_date_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_date_time_pick_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/info/app_phone_number_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../hooks/register_bio_hook.dart';
import '../../hooks/register_first_name_hook.dart';
import '../../hooks/register_residence_location_hook.dart';
import '../../hooks/register_username_hook.dart';
import '../../providers/register_controller_provider.dart';

class RegisterStep03View extends HookConsumerWidget {
  const RegisterStep03View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final usernameTextEditingController = useRegisterUsername(
      ref: ref,
    );

    final firstNameTextEditingController = useRegisterFirstName(
      ref: ref,
    );

    final lastNameTextEditingController = useRegisterLastName(
      ref: ref,
    );

    final bioTextEditingController = useRegisterBio(
      ref: ref,
    );

    final isFirstNameValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.isFirstNameValid,
      ),
    );

    final isFirstNameEmpty = ref
        .watch(
          registerControllerProvider.select(
            (value) => value.firstName,
          ),
        )
        .isEmpty;

    final isLastNameValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.isLastNameValid,
      ),
    );

    final isLastNameEmpty = ref
        .watch(
          registerControllerProvider.select(
            (value) => value.lastName,
          ),
        )
        .isEmpty;

    final isUsernameValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.isUsernameValid,
      ),
    );

    final isUsernameEmpty = ref
        .watch(
          registerControllerProvider.select(
            (value) => value.username,
          ),
        )
        .isEmpty;

    final isDateOfBirthPicked = ref.watch(
          registerControllerProvider.select(
            (value) => value.dateOfBirth,
          ),
        ) !=
        null;

    final isDateOfBirthValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.isDateOfBirthValid,
      ),
    );

    final isBioValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.isBioValid,
      ),
    );

    final inputIsValid = isFirstNameValid && isLastNameValid && isUsernameValid && isDateOfBirthValid && isBioValid;

    return Column(
      children: [
        // Personal title
        AppLabelValueWidget(
          label: context.localization.personalTitle,
          valueWidget: AppGenderPickerWidget<AuthPersonalTitleEnum>(
            genderEnumerations: AuthPersonalTitleEnum.values,
            genderEnumerationsLocalizations: [
              context.localization.mister,
              context.localization.misses,
            ],
            onChanged: (
              value,
            ) {
              final controller = ref.read(
                registerControllerProvider.notifier,
              );

              controller.updatePersonalTitle(
                personalTitle: value,
              );
            },
          ),
          // valueWidget: AppDropDownWidget<AuthPersonalTitleEnum>(
          //   builder: (
          //     context,
          //     index,
          //   ) {
          //     return AppTextWidget(
          //       'testing',
          //     );
          //   },
          //   items: AuthPersonalTitleEnum.values,
          //   selectedItem: AppTextWidget(
          //     'test',
          //   ),
          // ),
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
          description: isFirstNameEmpty
              ? null
              : !isFirstNameValid
                  ? context.localization.invalidFirstName
                  : null,
          descriptionColor: context.theme.colorScheme.error,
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
          description: isLastNameEmpty
              ? null
              : !isLastNameValid
                  ? context.localization.invalidLastName
                  : null,
          descriptionColor: context.theme.colorScheme.error,
          isRequired: true,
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
          description: isUsernameEmpty
              ? null
              : !isUsernameValid
                  ? context.localization.invalidUsername
                  : null,
          descriptionColor: context.theme.colorScheme.error,
          isRequired: true,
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
            dateTime: null,
            onChange: (dateTime) {
              if (dateTime == null) {
                return;
              }

              final controller = ref.read(
                registerControllerProvider.notifier,
              );

              controller.updateDateOfBirth(
                dateOfBirth: dateTime,
              );
            },
            canClear: false,
          ),
          description: !isDateOfBirthPicked
              ? null
              : !isDateOfBirthValid
                  ? context.localization.mustBe18YearsOld
                  : null,
          descriptionColor: context.theme.colorScheme.error,
          isRequired: true,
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
          description: !isBioValid ? context.localization.invalidBio : null,
          descriptionColor: context.theme.colorScheme.error,
        ),

        // Phone number
        // AppLabelValueWidget(
        //   label: context.localization.phoneNumber,
        //   valueWidget: AppPhoneNumberInfoWidget(
        //     phoneNumberInfo: PhoneNumberInfo.defaultObj(),
        //     isEnabled: true,
        //     onChanged: (value) {
        //       final controller = ref.read(
        //         registerControllerProvider.notifier,
        //       );
        //
        //       controller.updatePhoneNumber(
        //         phoneNumberInfo: value,
        //       );
        //     },
        //   ),
        //   isRequired: true,
        // ),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        Row(
          spacing: AppDimensions.marginOrPadding10,
          children: [
            // Back
            Expanded(
              flex: 1,
              child: AppButtonWidget(
                text: context.localization.back,
                textColor: context.theme.colorScheme.onSurface,
                color: context.theme.colorScheme.surface,
                isGradient: false,
                onPressed: () {
                  final controller = ref.read(
                    registerControllerProvider.notifier,
                  );

                  controller.step03Back();
                },
              ),
            ),

            // Next
            Expanded(
              flex: 2,
              child: AppButtonWidget(
                text: context.localization.next,
                disabled: !inputIsValid,
                isGradient: false,
                onPressed: () {
                  final controller = ref.read(
                    registerControllerProvider.notifier,
                  );

                  controller.step03Next();
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}