import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/hooks/login_password_hook.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/hooks/login_phone_number_or_email_hook.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../providers/auth_phone_number_or_email_title_provider.dart';
import '../../providers/login_controller_provider.dart';

class LoginFieldsView extends HookConsumerWidget {
  const LoginFieldsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final phoneNumberOrEmail = ref.watch(
      loginControllerProvider.select(
        (value) => value.phoneNumberOrEmail,
      ),
    );

    final password = ref.watch(
      loginControllerProvider.select(
        (value) => value.password,
      ),
    );

    final isPasswordValid = ref.watch(
      loginControllerProvider.select(
        (value) => value.isPasswordValid,
      ),
    );

    final isPasswordEmpty = password.isEmpty;

    final isPhoneNumberOrEmailValid = ref.watch(
      loginControllerProvider.select(
        (value) => value.isPhoneNumberOrEmailValid,
      ),
    );

    final isPhoneNumberOrEmailEmpty = phoneNumberOrEmail.isEmpty;

    final phoneNumberOrEmailTextEditingController = useLoginPhoneNumberOrEmail(
      initialText: phoneNumberOrEmail,
      ref: ref,
    );

    final passwordTextEditingController = useLoginPassword(
      initialText: password,
      ref: ref,
    );

    // Is this redundant synchronization?
    useEffect(
      () {
        if (phoneNumberOrEmailTextEditingController.text != phoneNumberOrEmail) {
          phoneNumberOrEmailTextEditingController.text = phoneNumberOrEmail;
        }

        if (passwordTextEditingController.text != password) {
          passwordTextEditingController.text = password;
        }

        return () {};
      },
      [
        phoneNumberOrEmail,
        password,
      ],
    );

    final title = ref.read(
      authPhoneNumberOrEmailTitleControllerProvider,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Phone number or email
        AppLabelValueWidget(
          label: title,
          valueWidget: AppTextFieldWidget(
            textAlign: TextAlign.start,
            textController: phoneNumberOrEmailTextEditingController,
            text: phoneNumberOrEmail,
            // textDirection: TextDirection.ltr,
            prefixIconData: MdiIcons.account,
            hintText: ' ',
            autofillHints: const [
              AutofillHints.email,
              AutofillHints.telephoneNumber,
            ],
            keyboardType: TextInputType.emailAddress,
          ),
          isRequired: true,
          description: isPhoneNumberOrEmailEmpty
              ? null
              : !isPhoneNumberOrEmailValid
                  ? context.localization.invalidEmail
                  : null,
          descriptionColor: context.theme.colorScheme.error,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Password
        AppLabelValueWidget(
          label: context.localization.password,
          valueWidget: Consumer(
            builder: (
              BuildContext context,
              WidgetRef widgetRef,
              Widget? widget,
            ) {
              final isPasswordShown = widgetRef.watch(
                loginControllerProvider.select(
                  (value) => value.isPasswordShown,
                ),
              );

              return AppTextFieldWidget(
                textAlign: TextAlign.start,
                enableSuggestions: false,
                autocorrect: false,
                textController: passwordTextEditingController,
                text: password,
                hintText: ' ',
                obscureText: !isPasswordShown,
                maxLines: 1,
                prefixIconData: Icons.lock,
                suffixIconData: isPasswordShown ? Icons.visibility : Icons.visibility_off,
                onSuffixIconTap: () {
                  widgetRef
                      .read(
                        loginControllerProvider.notifier,
                      )
                      .isFullScreenEnabledPasswordVisibility();
                },
                autofillHints: const [
                  AutofillHints.password,
                ],
                keyboardType: TextInputType.visiblePassword,
                textInputAction: TextInputAction.done,
              );
            },
          ),
          isRequired: true,
          description: isPasswordEmpty
              ? null
              : !isPasswordValid
                  ? context.localization.invalidPassword
                  : null,
          descriptionColor: context.theme.colorScheme.error,
        ),
      ],
    );
  }
}