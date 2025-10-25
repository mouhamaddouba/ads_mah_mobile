import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/confirm_account/providers/confirm_account_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/confirm_account/ui/confirm_account_ui_state.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'confirm_account_content.dart';
import 'widgets/views/confirm_account_app_bar_view.dart';

class ConfirmAccountPage extends ConsumerStatefulWidget {
  // final String phoneNumber;
  final String purpose;
  final String email;

  // final String password;

  const ConfirmAccountPage({
    super.key,
    // required this.phoneNumber,
    required this.purpose,
    required this.email,
    // required this.password,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ConfirmAccountPageState();
}

class _ConfirmAccountPageState extends ConsumerState<ConfirmAccountPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          confirmAccountControllerProvider.notifier,
        );

        controller.afterViewReady(
          // phoneNumber: widget.phoneNumber,
          purpose: widget.purpose,
          email: widget.email,
          // password: widget.password,
        );

        controller.prepareInitialData();
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBasePage(
      appBar: const ConfirmAccountAppBarView(),
      content: const ConfirmAccountContent(),
      withHorizontalPadding: false,
      backgroundColor: context.backgroundForSplashAndAuthPages,
      statusBarColor: context.backgroundForSplashAndAuthPages,
    );
  }
}