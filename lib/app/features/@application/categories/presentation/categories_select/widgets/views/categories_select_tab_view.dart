import 'package:collection/collection.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/categories_select_controller_provider.dart';
import '../../providers/categories_select_index_provider.dart';
import '../category_select_tab_widget.dart';

class CategoriesSelectTabView extends ConsumerWidget {
  final void Function(
    List<Category> categories,
  )? onDataReady;
  final void Function(
    List<Category> categories,
  )? onSelect;

  const CategoriesSelectTabView({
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

    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    return Container(
      width: context.width,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isDarkMode ? context.theme.colorScheme.primary : AppColors.black01,
          ),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppDimensions.marginOrPadding16,
          ),
          child: Wrap(
            alignment: WrapAlignment.start,
            runAlignment: WrapAlignment.start,
            spacing: AppDimensions.marginOrPadding00,
            runSpacing: AppDimensions.marginOrPadding00,
            direction: Axis.horizontal,
            verticalDirection: VerticalDirection.down,
            children: viewModels.mapIndexed(
              (index, contentType) {
                return ProviderScope(
                  overrides: [
                    categoriesSelectIndexProvider.overrideWithValue(
                      index,
                    ),
                  ],
                  child: CategorySelectTabWidget(
                    onDataReady: onDataReady,
                    onSelect: onSelect,
                  ),
                );
              },
            ).toList(),
          ),
        ),
      ),
    );
  }
}