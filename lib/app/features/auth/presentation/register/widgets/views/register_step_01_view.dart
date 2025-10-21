import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/providers/register_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/widgets/views/register_login_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../core/values/enums/auth_register_step_enum.dart';
import '../../hooks/register_email_hook.dart';
import 'register_submit_view.dart';

class RegisterStep01View extends HookConsumerWidget {
  const RegisterStep01View({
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

    final isLoading = isSendingPincode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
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

        if (isEmailExists)
          AppTextWidget(
            context.localization.emailAlreadyExists,
            textColor: context.theme.colorScheme.error,
            fontSize: AppDimensions.fontSize14,
            fontWeight: FontWeight.w800,
          ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Loading circle
        if (isLoading)
          Center(
            child: AppProgressWidget(
              color: context.theme.colorScheme.primary,
              size: AppDimensions.circleSize44,
            ),
          ),

        // Step navigation - next
        if (!isLoading)
          AppButtonWidget(
            text: context.localization.next,
            isGradient: false,
            disabled: !isEmailValid,
            onPressed: () {
              final controller = ref.read(
                registerControllerProvider.notifier,
              );

              controller.step01Next();
            },
          ),
      ],
    );
  }
}