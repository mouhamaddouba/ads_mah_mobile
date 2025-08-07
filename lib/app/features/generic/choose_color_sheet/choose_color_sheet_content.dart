import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'widgets/views/choose_color_sheet_list_view.dart';
import 'widgets/views/choose_color_sheet_submit_view.dart';

class ChooseColorSheetContent extends StatelessWidget {
  const ChooseColorSheetContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return ListView(
      shrinkWrap: true,
      children: const [
        // ChooseColor list
        ChooseColorSheetListView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Submit
        ChooseColorSheetSubmitView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
