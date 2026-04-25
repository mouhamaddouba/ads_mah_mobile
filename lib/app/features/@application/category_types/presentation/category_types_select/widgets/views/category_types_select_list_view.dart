import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../domain/entities/category_type.dart';
import '../../providers/category_types_select_controller_provider.dart';
import '../../providers/category_types_select_index_provider.dart';
import '../category_type_select_widget.dart';

class CategoryTypesSelectListView extends ConsumerWidget {
  final void Function(
    CategoryType categoryType,
  )? onSelect;

  const CategoryTypesSelectListView({
    super.key,
    required this.onSelect,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    var viewModels = ref.watch(
      categoryTypesSelectControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    if (viewModels.isEmpty) {
      return AppNoDataFoundWidget(
        onRefresh: () {
          final controller = ref.read(
            categoryTypesSelectControllerProvider.notifier,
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
      );
    }

    final isPaging = ref.watch(
      categoryTypesSelectControllerProvider.select(
        (value) => value.isPaging,
      ),
    );

    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: AppDimensions.height94,
        maxHeight: AppDimensions.height112,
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
              categoryTypesSelectIndexProvider.overrideWithValue(
                index,
              ),
            ],
            child: CategoryTypeSelectWidget(
              onSelect: (
                CategoryType categoryType,
              ) {
                onSelect?.call(
                  categoryType,
                );
              },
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
