import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/login_controller_provider.dart';

class LoginAsGuestView extends ConsumerWidget {
  const LoginAsGuestView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppTextWidget(
      context.localization.loginAsGuest,
      textAlign: TextAlign.center,
      textColor: context.theme.colorScheme.primary,
      fontWeight: FontWeight.w500,
      isUnderlineShown: true,
      onTap: () async {
        final controller = ref.read(
          loginControllerProvider.notifier,
        );
        controller.loginAsGuest(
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