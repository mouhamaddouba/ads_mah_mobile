import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_status_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ads_manage_controls_delete_input_view.dart';
import 'ads_manage_controls_pause_input_view.dart';
import 'ads_manage_controls_resume_input_view.dart';

class AdsManageControlsInputView extends StatelessWidget {
  const AdsManageControlsInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      spacing: AppDimensions.marginOrPadding10,
      children: [
        // Pause
        const AdsManageControlsPauseInputView(),

        // Resume
        const AdsManageControlsResumeInputView(),

        // Delete
        const AdsManageControlsDeleteInputView(),
      ],
    );
  }
}