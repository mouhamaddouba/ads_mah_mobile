import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

import '../ads_filter_header_widget.dart';
import 'ads_filter_ad_type_input_view.dart';

class AdsFilterAdTypeView extends StatelessWidget {
  const AdsFilterAdTypeView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdsFilterHeaderWidget(
          title: context.localization.adType,
          icon: Icons.compare_arrows_rounded,
        ),
        const SizedBox(height: 12),
        const AdsFilterAdTypeInputView(),
      ],
    );
  }
}
