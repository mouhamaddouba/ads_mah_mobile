import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/info/app_phone_number_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../hooks/register_residence_location_hook.dart';
import '../../../hooks/register_username_hook.dart';
import '../../../providers/register_controller_provider.dart';
import 'register_step_04_navigation_view.dart';
import 'register_step_04_residence_location_view.dart';

class RegisterStep04View extends StatelessWidget {
  const RegisterStep04View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Residence location
        const RegisterStep04ResidenceLocationView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Tip
        AppTextWidget(
          context.localization.locationOfResidenceHelpsShowingRelativeAds,
          fontSize: AppDimensions.fontSize14,
          textColor: AppColors.yellow01,
          textAlign: TextAlign.center,
          fontWeight: FontWeight.w800,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        const RegisterStep04NavigationView(),
      ],
    );
  }
}