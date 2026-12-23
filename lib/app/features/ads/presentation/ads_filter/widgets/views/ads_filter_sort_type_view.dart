import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

import '../ads_filter_header_widget.dart';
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
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdsFilterHeaderWidget(
          title: context.localization.sortBy,
          icon: Icons.swap_vert_rounded,
        ),
        const SizedBox(height: 12),
        const AdsFilterSortTypeInputView(),
      ],
    );
  }
}
