import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../ads_filter_header_widget.dart';
import 'ads_filter_sort_type_input_view.dart';

class AdsFilterSortTypeView extends StatelessWidget {
  const AdsFilterSortTypeView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AdsFilterHeaderWidget(
          title: context.localization.sortBy,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Input
        const AdsFilterSortTypeInputView(),
      ],
    );
  }
}