import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_filter_controller_provider.dart';
import '../ads_filter_category_spec_options_header_widget.dart';
import '../ads_filter_category_widget.dart';

class AdsFilterCategoryOptionsView extends ConsumerWidget {
  final List<Category>? categories;

  const AdsFilterCategoryOptionsView({
    super.key,
    required this.categories,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final categoryIdToCategory = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.categoryIdToCategory,
      ),
    );

    final parentCategory = categoryIdToCategory[categories?.firstOrNull?.parent?.id ?? -1];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
      physics: const BouncingScrollPhysics(),
      children: [
        AdsFilterCategorySpecOptionsHeaderWidget(
          title: parentCategory?.title ?? context.localization.categories,
        ),
        const SizedBox(height: 14),
        AppSettleIn(
          child: AdsFilterCategoryWidget(
            isRoot: parentCategory == null,
            isChooseAllOrThisCategory: true,
            category: parentCategory,
          ),
        ),
        if (categories.isNotNullOrEmpty)
          for (final (i, category) in categories!.indexed)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: AppSettleIn(
                index: i + 1,
                offsetY: 12,
                child: AdsFilterCategoryWidget(
                  category: category,
                ),
              ),
            ),
      ],
    );
  }
}
