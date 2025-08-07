import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/category_type.dart';
import 'widgets/views/category_types_select_list_view.dart';

class CategoryTypesSelectContent extends ConsumerWidget {
  final void Function(
    CategoryType categoryType,
  )? onSelect;

  const CategoryTypesSelectContent({
    super.key,
    required this.onSelect,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return CategoryTypesSelectListView(
      onSelect: (
        CategoryType categoryType,
      ) {
        return onSelect?.call(
          categoryType,
        );
      },
    );
  }
}
