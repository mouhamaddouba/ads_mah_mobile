import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../categories/domain/entities/category.dart';
import 'widgets/views/categories_grid_view.dart';
import 'widgets/views/categories_header_view.dart';

class CategoriesContent extends ConsumerWidget {
  final void Function(
    Category category,
  )? onSelect;

  const CategoriesContent({
    super.key,
    required this.onSelect,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return ListView(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: ClampingScrollPhysics(),
      children: [
        // Header
        CategoriesHeaderView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Categories
        CategoriesGridView(
          onSelect: (
            Category category,
          ) {
            return onSelect?.call(
              category,
            );
          },
        ),
      ],
    );
  }
}