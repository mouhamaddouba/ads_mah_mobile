import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/reset_password/providers/reset_password_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'reset_password_content.dart';
import 'widgets/views/reset_password_app_bar_view.dart';

class ResetPasswordPage extends ConsumerStatefulWidget {
  final String phoneNumberOrEmail;

  const ResetPasswordPage({
    super.key,
    required this.phoneNumberOrEmail,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends ConsumerState<ResetPasswordPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          resetPasswordControllerProvider.notifier,
        );

        controller.afterViewReady(
          phoneNumberOrEmail: widget.phoneNumberOrEmail,
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBasePage(
      content: const ResetPasswordContent(),
      appBar: const ResetPasswordAppBarView(),
      withHorizontalPadding: false,
      backgroundColor: context.backgroundForSplashAndAuthPages,
      statusBarColor: context.backgroundForSplashAndAuthPages,
    );
  }
}
