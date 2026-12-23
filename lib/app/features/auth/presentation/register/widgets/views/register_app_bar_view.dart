import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:flutter/material.dart';

/// Register app bar: just the way back; the title lives in the page itself.
class RegisterAppBarView extends StatelessWidget {
  const RegisterAppBarView({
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
