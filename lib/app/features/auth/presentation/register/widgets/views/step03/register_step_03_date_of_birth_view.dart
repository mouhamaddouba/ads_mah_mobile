import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_date_time_pick_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/enums/auth_personal_title_enum.dart';
import '../../../providers/register_controller_provider.dart';

class RegisterStep03DateOfBirthView extends HookConsumerWidget {
  const RegisterStep03DateOfBirthView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isDateOfBirthPicked = useState<bool>(
      false,
    );

    final isDateOfBirthValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.isDateOfBirthValid,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.dateOfBirth,
      valueWidget: AppDateTimePickWidget(
        withTime: false,
        dateTime: null,
        onChange: (
          DateTime? dateTime,
        ) {
          if (dateTime == null) {
            return;
          }

          isDateOfBirthPicked.value = true;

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
              dateOfBirth: dateTime,
            ),
          );
        },
        canClear: false,
      ),
      isRequired: true,
      description: !isDateOfBirthPicked.value
          ? null
          : isDateOfBirthValid
              ? null
              : context.localization.mustBe18YearsOld,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}
