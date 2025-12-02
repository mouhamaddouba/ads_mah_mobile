import 'package:ads_mah_mobile/app/features/ads/presentation/ads/widgets/ads_category_filter_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/ads_controller_provider.dart';

class AdsFilterCategoryView extends ConsumerWidget {
  const AdsFilterCategoryView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final categories = ref.watch(
      adsControllerProvider.select(
        (value) => value.categories,
      ),
    );

    return AdsCategoryFilterWidget(
      categories: categories,
    );
  }
}