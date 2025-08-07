import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/providers/login_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LoginSubmitView extends ConsumerWidget {
  const LoginSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      loginControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    return isLoading
        ? const AppProgressWidget()
        : AppButtonWidget(
            text: context.localization.login,
            isGradient: true,
            onPressed: () {
              final controller = ref.read(
                loginControllerProvider.notifier,
              );
              controller.login(
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                    onOk: () {
                      context.pop();
                    },
                  );
                },
              );
            },
          );
  }
}
