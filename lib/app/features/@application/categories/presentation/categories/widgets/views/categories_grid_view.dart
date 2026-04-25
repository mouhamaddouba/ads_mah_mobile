import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/categories_controller_provider.dart';
import '../../providers/categories_index_provider.dart';
import '../category_widget.dart';

class CategoriesGridView extends ConsumerWidget {
  final void Function(
    Category category,
  )? onSelect;

  const CategoriesGridView({
    super.key,
    required this.onSelect,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      categoriesControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    if (viewModels.isEmpty) {
      return Center(
        child: AppNoDataFoundWidget(
          onRefresh: () {
            final controller = ref.read(
              categoriesControllerProvider.notifier,
            );
            controller.refresh(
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
        ),
      );
    }

    final isPaging = ref.watch(
      categoriesControllerProvider.select(
        (value) => value.isPaging,
      ),
    );

    return GridView.builder(
      padding: EdgeInsets.zero,
      physics: ClampingScrollPhysics(),
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      itemCount: viewModels.length,
      itemBuilder: (
        BuildContext context,
        int index,
      ) {
        if (isPaging && index == viewModels.length) {
          return const Center(
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                top: AppDimensions.marginOrPadding10,
              ),
              child: AppProgressWidget(),
            ),
          );
        }

        return ProviderScope(
          overrides: [
            categoriesIndexProvider.overrideWithValue(
              index,
            ),
          ],
          child: CategoryWidget(
            onSelect: (
              Category category,
            ) {
              return onSelect?.call(
                category,
              );
            },
          ),
        );
      },
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: CategoryWidget.crossAxisCount,
        mainAxisSpacing: AppDimensions.marginOrPadding10,
        crossAxisSpacing: AppDimensions.marginOrPadding10,
        childAspectRatio: 1.0,
      ),
    );
  }
}