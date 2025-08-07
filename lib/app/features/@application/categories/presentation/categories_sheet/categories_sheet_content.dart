import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'widgets/views/categories_sheet_grid_view.dart';

class CategoriesSheetContent extends ConsumerWidget {
  const CategoriesSheetContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return const CategoriesSheetGridView().addMargin(
      bottom: AppDimensions.marginOrPadding16,
    );
  }
}
