import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../categories/domain/entities/category.dart';
import 'categories_content.dart';
import 'providers/categories_controller_provider.dart';
import 'view_models/category_view_model.dart';

class CategoriesView extends ConsumerStatefulWidget {
  final bool forceRefresh;
  final List<CategoryViewModel> viewModels;
  final String? categoryTypeId;
  final String? parentId;
  final String? storeId;
  final void Function(
    Category category,
  )? onSelect;

  const CategoriesView({
    super.key,
    required this.forceRefresh,
    required this.viewModels,
    required this.categoryTypeId,
    required this.parentId,
    required this.storeId,
    required this.onSelect,
  });

  @override
  ConsumerState<CategoriesView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends ConsumerState<CategoriesView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          categoriesControllerProvider.notifier,
        );
        controller.afterViewReady(
          forceRefresh: widget.forceRefresh,
          viewModels: widget.viewModels,
          categoryTypeId: widget.categoryTypeId,
          parentId: widget.parentId,
          storeId: widget.storeId,
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return CategoriesContent(
      onSelect: (
        Category category,
      ) {
        widget.onSelect?.call(
          category,
        );
      },
    );
  }
}