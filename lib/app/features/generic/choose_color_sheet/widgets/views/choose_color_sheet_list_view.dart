import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/generic/choose_color_sheet/providers/color_widget_index_provider.dart';
import 'package:ads_mah_mobile/app/features/generic/choose_color_sheet/providers/colors_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../color_widget.dart';

class ChooseColorSheetListView extends ConsumerWidget {
  const ChooseColorSheetListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final colors = ref.read(
      colorsProvider,
    );

    return Center(
      child: Wrap(
        alignment: WrapAlignment.start,
        crossAxisAlignment: WrapCrossAlignment.start,
        verticalDirection: VerticalDirection.down,
        runAlignment: WrapAlignment.start,
        runSpacing: AppDimensions.marginOrPadding10,
        spacing: AppDimensions.marginOrPadding10,
        children: [
          for (int i = 0; i < colors.length; i++)
            ProviderScope(
              overrides: [
                colorWidgetIndexProvider.overrideWithValue(
                  i,
                ),
              ],
              child: const ColorWidget(),
            ),
        ],
      ),
    );
  }
}
