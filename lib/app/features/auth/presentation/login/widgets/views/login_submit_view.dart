import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/providers/login_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/routing/login_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'login_two_factor_authentication_view.dart';

class LoginSubmitView extends ConsumerWidget {
  const LoginSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoggingIn = ref.watch(
      loginControllerProvider.select(
        (value) => value.isLoggingIn,
      ),
    );

    final isEmailValid = ref.watch(
      loginControllerProvider.select(
        (value) => value.user.isEmailValid,
      ),
    );

    final isPasswordValid = ref.watch(
      loginControllerProvider.select(
        (value) => value.isPasswordValid,
      ),
    );

    final isInputValid = isEmailValid && isPasswordValid;

    // if (isLoggingIn) {
    //   return const AppProgressWidget();
    // }

    return AppButtonWidget(
      text: isLoggingIn ? '' : context.localization.login,
      icon: !isLoggingIn
          ? null
          : AppProgressWidget(
              size: AppDimensions.circleSize20,
              lineWidth: AppDimensions.thickness03,
              color: context.theme.colorScheme.surface,
            ),
      isGradient: false,
      disabled: !isInputValid,
      onPressed: () {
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
    );
  }
}