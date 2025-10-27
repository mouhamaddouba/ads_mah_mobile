import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/enums/auth_personal_title_enum.dart';
import '../../../providers/register_controller_provider.dart';

class RegisterStep03PersonalTitleView extends ConsumerWidget {
  const RegisterStep03PersonalTitleView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppLabelValueWidget(
      label: context.localization.personalTitle,
      valueWidget: AppGenderPickerWidget<AuthPersonalTitleEnum>(
        genderEnumerations: AuthPersonalTitleEnum.values,
        genderEnumerationsLocalizations: [
          context.localization.mister,
          context.localization.misses,
        ],
        onChanged: (
          AuthPersonalTitleEnum value,
        ) {
          final controller = ref.read(
            registerControllerProvider.notifier,
          );
          final user = ref
              .read(
                registerControllerProvider,
              )
              .user;
          controller.updateUser(
            user: user.copyWith(
              personalTitle: value,
            ),
          );
        },
      ),
      isRequired: true,
    );
  }
}
