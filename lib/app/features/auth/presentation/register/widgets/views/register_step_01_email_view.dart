import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../hooks/register_email_hook.dart';
import '../../providers/register_controller_provider.dart';

class RegisterStep01EmailView extends HookConsumerWidget {
  const RegisterStep01EmailView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final emailTextEditingController = useRegisterEmail(
      ref: ref,
    );

    final isEmailValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.isEmailValid,
      ),
    );

    final isEmailEmpty = ref
        .watch(
          registerControllerProvider.select(
            (value) => value.email,
          ),
        )
        .isEmpty;

    final isSendingPincode = ref.watch(
      registerControllerProvider.select(
        (value) => value.isSendingPincode,
      ),
    );

    final isEmailExists = ref.watch(
      registerControllerProvider.select(
        (value) => value.isEmailExists,
      ),
    );

    return Column(
      children: [
        // Email address
        AppLabelValueWidget(
          label: context.localization.email,
          valueWidget: AppTextFieldWidget(
            // textColor: isEmailValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
            isEnabled: !isSendingPincode,
            textDirection: TextDirection.ltr,
            textController: emailTextEditingController,
            hintText: ' ',
            prefixIconData: MdiIcons.email,
            textAlign: TextAlign.start,
            keyboardType: TextInputType.emailAddress,
          ),
          isRequired: true,
          description: isEmailEmpty
              ? null
              : !isEmailValid
                  ? context.localization.invalidEmail
                  : null,
          descriptionColor: context.theme.colorScheme.error,
        ),

        // Space
        if (isEmailExists)
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

        // Email exists
        if (isEmailExists)
          AppTextWidget(
            context.localization.emailAlreadyExists,
            textColor: context.theme.colorScheme.error,
            fontSize: AppDimensions.fontSize14,
            fontWeight: FontWeight.w800,
          ),
      ],
    );
  }
}