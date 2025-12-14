import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'ads_manage_controls_input_view.dart';
import 'ads_manage_controls_select_all_view.dart';
import 'ads_manage_controls_selected_ads_count_view.dart';

class AdsManageControlsView extends StatelessWidget {
  const AdsManageControlsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      children: [
        // Select all
        const AdsManageControlsSelectAllView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Count
        const AdsManageControlsSelectedAdsCountView(),

        // Spacer
        const Spacer(),

        // Input
        const AdsManageControlsInputView(),
      ],
    );
  }
}