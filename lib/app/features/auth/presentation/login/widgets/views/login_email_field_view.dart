import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/features/auth/presentation/login/hooks/login_email_hook.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/providers/login_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/routing/login_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import 'login_two_factor_authentication_view.dart';

class LoginEmailFieldView extends HookConsumerWidget {
  const LoginEmailFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final email = ref.watch(
      loginControllerProvider.select(
        (value) => value.user.email,
      ),
    );

    final emailTextEditingController = useLoginEmail(
      ref: ref,
      initialText: email,
    );

    final isEmailValid = ref.read(
      loginControllerProvider.select(
        (value) => value.user.isEmailValid,
      ),
    );

    final isLoggingIn = ref.watch(
      loginControllerProvider.select(
        (value) => value.isLoggingIn,
      ),
    );

    final isPasswordValid = ref.watch(
      loginControllerProvider.select(
        (value) => value.isPasswordValid,
      ),
    );

    final isInputValid = isEmailValid && isPasswordValid && !isLoggingIn;

    final isEmailEmpty = emailTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.email,
      valueWidget: AppTextFieldWidget(
        text: email,
        textController: emailTextEditingController,
        isEnabled: !isLoggingIn,
        hintText: ' ',
        prefixIconData: MdiIcons.email,
        textAlign: TextAlign.start,
        keyboardType: TextInputType.emailAddress,
        textInputAction: TextInputAction.done,
        onFieldSubmitted: (
          String text,
        ) async {
          if (!isInputValid) {
            return;
          }

          final controller = ref.read(
            loginControllerProvider.notifier,
          );

          controller.login(
            onSuccess: (
              bool isTwoFactorAuthenticationRequired,
              String message,
            ) async {
              if (isTwoFactorAuthenticationRequired) {
                await context.showAlertDialog(
                  dialogTypeEnum: DialogTypeEnum.neutral,
                  content: LoginTwoFactorAuthenticationView(),
                  onClose: () async {},
                );
              }
              if (!isTwoFactorAuthenticationRequired) {
                context.loginToDashboard();
              }
            },
            onFailure: (
              String message,
              DialogTypeEnum dialogTypeEnum,
            ) async {
              await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
            },
          );
        },
      ),
      isRequired: true,
      description: isEmailEmpty
          ? null
          : isEmailValid
              ? null
              : context.localization.invalidEmail,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}