import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/categories_select_controller_provider.dart';
import '../../providers/categories_select_index_provider.dart';
import '../category_select_widget.dart';

class CategoriesSelectListView extends ConsumerWidget {
  final void Function(
    List<Category> categories,
  )? onDataReady;
  final void Function(
    List<Category> categories,
  )? onSelect;

  const CategoriesSelectListView({
    super.key,
    required this.onDataReady,
    required this.onSelect,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isPaging = ref.watch(
      categoriesSelectControllerProvider.select(
        (value) => value.isPaging,
      ),
    );

    final viewModels = ref.watch(
      categoriesSelectControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    if (viewModels.isEmpty) {
      return AppNoDataFoundWidget(
        onRefresh: () {
          final controller = ref.read(
            categoriesSelectControllerProvider.notifier,
          );
          controller.refresh(
            onDataReady: onDataReady,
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
    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: AppDimensions.height120,
        maxHeight: AppDimensions.height120,
      ),
      child: ListView.separated(
        padding: EdgeInsetsDirectional.only(
          start: AppDimensions.marginOrPadding16,
          end: AppDimensions.marginOrPadding16,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: viewModels.length,
        physics: AlwaysScrollableScrollPhysics(),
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
              categoriesSelectIndexProvider.overrideWithValue(
                index,
              ),
            ],
            child: CategorySelectWidget(
              onSelect: onSelect,
            ),
          );
        },
        separatorBuilder: (
          BuildContext context,
          int index,
        ) {
          return const Gap(
            AppDimensions.marginOrPadding10,
          );
        },
      ),
    );
  }
}