import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/features/auth/presentation/reset_password/providers/reset_password_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ResetPasswordSubmitView extends ConsumerWidget {
  const ResetPasswordSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      resetPasswordControllerProvider.select(
        (value) => value.isResettingPassword,
      ),
    );

    return isLoading
        ? const AppProgressWidget()
        : AppButtonWidget(
            text: context.localization.reset,
            isGradient: true,
            onPressed: () {
              ref
                  .read(
                resetPasswordControllerProvider.notifier,
              )
                  .resetPassword(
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
