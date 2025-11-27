import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../ads_category_title_filter_chip_widget.dart';

class AdsCategoryTitleFilterInputView extends ConsumerWidget {
  const AdsCategoryTitleFilterInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final adCategoryTitleToAdOccurrences = ref.watch(
      adsControllerProvider.select(
        (value) => value.adCategoryTitleToAdOccurrences,
      ),
    );

    final adsCategoryTitles = adCategoryTitleToAdOccurrences.keys.toSet();

    return Wrap(
      spacing: AppDimensions.marginOrPadding10,
      runSpacing: AppDimensions.marginOrPadding10,
      children: adsCategoryTitles.map(
        (
          String categoryTitle,
        ) {
          return AdsCategoryTitleFilterChipWidget(
            categoryTitle: categoryTitle,
          );
        },
      ).toList(),
    );
  }
}