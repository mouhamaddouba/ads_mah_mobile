import 'package:ads_mah_mobile/app/features/@application/fields/presentation/providers/fields_list_view_models_provider.dart';
import 'package:ads_mah_mobile/app/features/@application/fields/presentation/widget/views/fields_list_view.dart';
import 'package:ads_mah_mobile/app/features/@application/products/core/enum/product_type_enum.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/product_details_controller_provider.dart';

class ProductDetailsFieldsListView extends ConsumerWidget {
  const ProductDetailsFieldsListView({super.key});

  @override
  Widget build(BuildContext context,
      WidgetRef ref,) {
    final productViewModel = ref.watch(
      productDetailsControllerProvider.select(
            (value) => value.productViewModel,
      ),
    );

    final viewModels 
      = productViewModel.fieldsItemViewModels ?? [];

    final isSimpleOrEmpty = viewModels.isEmpty ||
        productViewModel.type == ProductTypeEnum.variations.key;

    if (isSimpleOrEmpty) {
      return SizedBox.shrink();
    }

    return ProviderScope(
      overrides: [
        fieldsListViewModelsProvider.overrideWithValue(
          viewModels,
        ),
      ],
      child: const FieldsListView(),
    );
  }
}
