import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'settings_online_status_visibility_input_view.dart';

class SettingsOnlineStatusVisibilityView extends StatelessWidget {
  const SettingsOnlineStatusVisibilityView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Online status visibility
        const SettingsOnlineStatusVisibilityInputView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Tip
        AppTextWidget(
          context.localization.onlineStatusVisibilityTip,
          fontSize: AppDimensions.fontSize14,
          textColor: AppColors.orange01,
          // textAlign: TextAlign.center,
          fontWeight: FontWeight.w800,
        ),
      ],
    );
  }
}