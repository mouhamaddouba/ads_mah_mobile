import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../categories/domain/entities/category.dart';
import 'categories_select_content.dart';
import 'providers/categories_select_controller_provider.dart';

class CategoriesSelectView extends ConsumerStatefulWidget {
  final String? categoryTypeId;
  final String? parentId;
  final String? storeId;
  final bool isTabMode;
  final bool isMultiple;
  final void Function(
    List<Category> categories,
  )? onSelect;
  final void Function(
    List<Category> categories,
  )? onDataReady;

  const CategoriesSelectView({
    super.key,
    this.categoryTypeId,
    this.parentId,
    this.storeId,
    required this.isTabMode,
    required this.isMultiple,
    required this.onSelect,
    required this.onDataReady,
  });

  @override
  ConsumerState<CategoriesSelectView> createState() => _CategoriesSelectViewState();
}

class _CategoriesSelectViewState extends ConsumerState<CategoriesSelectView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          categoriesSelectControllerProvider.notifier,
        );
        controller.afterViewReady(
          categoryTypeId: widget.categoryTypeId,
          parentId: widget.parentId,
          storeId: widget.storeId,
          isTabMode: widget.isTabMode,
          isMultiple: widget.isMultiple,
          onDataReady: widget.onDataReady,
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
    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          categoriesSelectControllerProvider.notifier,
        );
        controller.updateParentId(
          value: widget.parentId,
          onDataReady: widget.onDataReady,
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

    return CategoriesSelectContent(
      onDataReady: widget.onDataReady,
      onSelect: widget.onSelect,
    );
  }
}