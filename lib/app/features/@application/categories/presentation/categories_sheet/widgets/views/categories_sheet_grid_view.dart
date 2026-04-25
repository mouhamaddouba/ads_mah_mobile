import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/presentation/categories/categories_view.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/presentation/categories/providers/categories_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../categories/domain/entities/category.dart';
import '../../providers/categories_sheet_controller_provider.dart';

class CategoriesSheetGridView extends ConsumerWidget {
  const CategoriesSheetGridView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final forceRefresh = ref.watch(
      categoriesSheetControllerProvider.select(
        (value) => value.forceRefresh,
      ),
    );
    final viewModels = ref.watch(
      categoriesSheetControllerProvider.select(
        (value) => value.viewModels,
      ),
    );
    final categoryTypeId = ref.watch(
      categoriesSheetControllerProvider.select(
        (value) => value.categoryTypeId,
      ),
    );

    final storeId = ref.watch(
      categoriesSheetControllerProvider.select(
        (value) => value.storeId,
      ),
    );

    if (forceRefresh) {
      AppFunctionUtils.delay(
        callback: () {
          final controller = ref.read(
            categoriesControllerProvider.notifier,
          );
          controller.getAll(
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

    if (viewModels.isEmpty) {
      return SizedBox.shrink();
    }

    return CategoriesView(
      forceRefresh: forceRefresh,
      viewModels: viewModels,
      categoryTypeId: categoryTypeId,
      parentId: null,
      storeId: storeId,
      onSelect: (
        Category category,
      ) {
        context.pop(
          {
            AppRouterKeys.category: category,
          },
        );
      },
    );
  }
}