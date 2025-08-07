import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:flutter/material.dart';

import 'forgot_password_content.dart';
import 'widgets/views/forgot_password_app_bar_view.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBasePage(
      content: const ForgotPasswordContent(),
      appBar: const ForgotPasswordAppBarView(),
      withHorizontalPadding: false,
      backgroundColor: context.backgroundForSplashAndAuthPages,
      statusBarColor: context.backgroundForSplashAndAuthPages,
    );
  }
}
