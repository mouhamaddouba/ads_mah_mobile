import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/hooks/register_email_hook.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/hooks/register_username_hook.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/hooks/register_password_hook.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/info/app_phone_number_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../providers/register_controller_provider.dart';
import 'register_role_view.dart';

/// UNUSED CLASS
class RegisterStep02FieldsView extends HookConsumerWidget {
  const RegisterStep02FieldsView({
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

    // final emailTextEditingController = useRegisterEmail(
    //   ref: ref,
    // );

    final passwordTextEditingController = useRegisterPassword(
      ref: ref,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Account Type
        // const RegisterRoleView(),

        // Space
        // const Gap(
        //   AppDimensions.marginOrPadding10,
        // ),

        // User name
        AppLabelValueWidget(
          label: context.localization.username,
          valueWidget: AppTextFieldWidget(
            textAlign: TextAlign.start,
            textController: usernameTextEditingController,
            prefixIconData: MdiIcons.account,
            hintText: ' ',
          ),
          isRequired: true,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Phone number
        AppLabelValueWidget(
          label: context.localization.phoneNumber,
          valueWidget: AppPhoneNumberInfoWidget(
            phoneNumberInfo: PhoneNumberInfo.defaultObj(),
            isEnabled: true,
            onChanged: (value) {
              final controller = ref.read(
                registerControllerProvider.notifier,
              );

              // controller.updatePhoneNumber(
              //   phoneNumberInfo: value,
              // );
            },
          ),
          isRequired: true,
        ),

        // Space
        // const Gap(
        //   AppDimensions.marginOrPadding10,
        // ),
        //
        // Email - already passed from previous step
        // AppLabelValueWidget(
        //   label: context.localization.email,
        //   valueWidget: AppTextFieldWidget(
        //     textController: emailTextEditingController,
        //     hintText: ' ',
        //     prefixIconData: MdiIcons.email,
        //     textAlign: TextAlign.start,
        //     keyboardType: TextInputType.emailAddress,
        //   ),
        //   isRequired: true,
        // ),

        // Space
        // const Gap(
        //   AppDimensions.marginOrPadding10,
        // ),
        //
        // Password will be passed in the next step
        // AppLabelValueWidget(
        //   label: context.localization.password,
        //   valueWidget: Consumer(
        //     builder: (
        //       BuildContext context,
        //       WidgetRef ref,
        //       Widget? child,
        //     ) {
        //       final password = ref.watch(
        //         registerControllerProvider.select(
        //           (value) => value.password,
        //         ),
        //       );
        //
        //       final isPasswordShown = ref.watch(
        //         registerControllerProvider.select(
        //           (value) => value.isPasswordShown,
        //         ),
        //       );
        //
        //       return AppTextFieldWidget(
        //         textAlign: TextAlign.start,
        //         textController: passwordTextEditingController,
        //         text: password,
        //         hintText: ' ',
        //         obscureText: !isPasswordShown,
        //         maxLines: 1,
        //         prefixIconData: Icons.lock,
        //         suffixIconData: isPasswordShown ? Icons.visibility : Icons.visibility_off,
        //         onSuffixIconTap: () {
        //           ref
        //               .read(
        //                 registerControllerProvider.notifier,
        //               )
        //               .isFullScreenEnabledPasswordVisibility();
        //         },
        //         textInputAction: TextInputAction.done,
        //       );
        //     },
        //   ),
        //   isRequired: true,
        // ),
      ],
    );
  }
}