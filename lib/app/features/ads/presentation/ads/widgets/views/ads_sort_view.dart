import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'ads_sort_input_view.dart';

class AdsSortView extends StatelessWidget {
  const AdsSortView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      children: [
        // Title
        AppTextWidget(
          context.localization.sortBy,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Input
        const Expanded(
          child: AdsSortInputView(),
        ),
      ],
    );
  }
}