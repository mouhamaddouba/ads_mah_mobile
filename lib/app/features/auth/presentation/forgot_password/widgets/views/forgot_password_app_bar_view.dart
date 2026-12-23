import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:flutter/material.dart';

/// Forgot password app bar: just the way back; the title lives in the page itself.
class ForgotPasswordAppBarView extends StatelessWidget {
  const ForgotPasswordAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return const Row(
      children: [
        AppBackWidget(),
      ],
    );
  }
}
