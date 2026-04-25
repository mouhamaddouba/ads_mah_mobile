import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../categories/domain/entities/category.dart';
import '../providers/categories_select_controller_provider.dart';
import '../providers/categories_select_index_provider.dart';

class CategorySelectTabWidget extends ConsumerWidget {
  final void Function(
    List<Category> categories,
  )? onDataReady;
  final void Function(
    List<Category> categories,
  )? onSelect;

  const CategorySelectTabWidget({
    super.key,
    required this.onDataReady,
    required this.onSelect,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      categoriesSelectControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    if (!viewModels.isNotEmpty) {
      return Center(
        child: AppNoDataFoundWidget(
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
        ),
      );
    }

    final isLoading = ref.watch(
      categoriesSelectControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    var selectedCategories = ref.watch(
      categoriesSelectControllerProvider.select(
        (value) => value.selectedCategories,
      ),
    );

    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    final index = ref.watch(
      categoriesSelectIndexProvider,
    );

    final viewModel = viewModels[index];
    final category = viewModel.data;
    final isSelected = viewModels[index].isSelected;
    // final name = category.name ?? '';

    return AppSkeletonizerWidget(
      isLoading: isLoading,
      child: Container(
        decoration: BoxDecoration(
          border: !isSelected
              ? null
              : Border(
                  bottom: BorderSide(
                    color: isDarkMode ? context.theme.colorScheme.primary : AppColors.black01,
                    width: AppDimensions.thickness02,
                  ),
                ),
        ),
        child: AppTextWidget(
          // name,
          '',
          textColor: isDarkMode ? context.theme.colorScheme.primary : null,
          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
          withBackground: true,
          backgroundColor: AppColors.transparent,
          isChip: true,
          isCenterVertical: true,
          onWidgetTap: () {
            final controller = ref.read(
              categoriesSelectControllerProvider.notifier,
            );
            controller.select(
              index: index,
            );

            selectedCategories = ref
                .read(
                  categoriesSelectControllerProvider,
                )
                .selectedCategories;

            onSelect?.call(
              selectedCategories,
            );
          },
        ),
      ),
    );
  }
}