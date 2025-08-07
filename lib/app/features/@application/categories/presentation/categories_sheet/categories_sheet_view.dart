import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../categories/view_models/category_view_model.dart';
import 'categories_sheet_content.dart';
import 'providers/categories_sheet_controller_provider.dart';

class CategoriesSheetView extends ConsumerStatefulWidget {
  final bool forceRefresh;
  final List<CategoryViewModel> viewModels;
  final String? categoryTypeId;
  final String? storeId;

  const CategoriesSheetView({
    super.key,
    this.forceRefresh = false,
    required this.viewModels,
    required this.categoryTypeId,
    required this.storeId,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CategoriesSheetViewState();
}

class _CategoriesSheetViewState extends ConsumerState<CategoriesSheetView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          categoriesSheetControllerProvider.notifier,
        );
        controller.afterViewReady(
          forceRefresh: widget.forceRefresh,
          viewModels: widget.viewModels,
          categoryTypeId: widget.categoryTypeId,
          storeId: widget.storeId,
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBottomSheetTemplateWidget(
      content: const CategoriesSheetContent(),
    );
  }
}
