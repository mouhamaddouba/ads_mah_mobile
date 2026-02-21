import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'settings_residence_location_input_view.dart';
import 'settings_residence_location_save_view.dart';

class SettingsResidenceLocationView extends StatelessWidget {
  const SettingsResidenceLocationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: const [
        // Residence location
        SettingsResidenceLocationInputView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Save
        SettingsResidenceLocationSaveView(),
      ],
    );
  }
}
