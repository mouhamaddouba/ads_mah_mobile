import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'ads_category_title_filter_input_view.dart';

class AdsCategoryTitleFilterView extends StatelessWidget {
  const AdsCategoryTitleFilterView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        AppTextWidget(
          context.localization.filterBy,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Input
        AdsCategoryTitleFilterInputView(),
      ],
    );
  }
}