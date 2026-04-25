import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/presentation/categories/view_models/category_view_model.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/presentation/categories_sheet/categories_sheet_view.dart';
import 'package:ads_mah_mobile/app/features/dashboard/core/enum/dashboard_page_enum.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_search_bar_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/products_controller_provider.dart';

class ProductsAppBarView extends ConsumerWidget {
  const ProductsAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final category = ref.watch(
    //   productsControllerProvider.select(
    //     (value) => value.category,
    //   ),
    // );

    final isShowMap = ref.watch(
      productsControllerProvider.select(
        (value) => value.isShowMap,
      ),
    );

    final controller = ref.read(
      productsControllerProvider.notifier,
    );

    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    return AppSearchBarWidget(
      isSearching: true,
      withBack: false,
      onBack: () async {
        final controller = ref.read(
          dashboardControllerProvider.notifier,
        );
        controller.updateSelectedPageKey(
          value: DashboardPageEnum.home.key,
        );
      },
      // titleWidget: AppTextWidget(
      //   category.name ?? '',
      //   textAlign: TextAlign.start,
      //   fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
      //   textColor: context.theme.textTheme.headlineSmall!.color,
      //   fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
      //   maxLines: 1,
      //   isExpanded: true,
      //   withBackground: true,
      //   height: AppDimensions.height40,
      //   backgroundColor: context.theme.scaffoldBackgroundColor,
      //   suffix: AppIconWidget(
      //     iconData: Icons.arrow_drop_down_outlined,
      //     color: isDarkMode ? context.theme.colorScheme.onPrimary : context.theme.colorScheme.primary,
      //   ),
      //   onWidgetTap: () async {
      //     final categories = ref
      //         .read(
      //           productsControllerProvider,
      //         )
      //         .categories;
      //
      //     final result = await context.showAppModalBottomSheet(
      //       widget: CategoriesSheetView(
      //         forceRefresh: false,
      //         viewModels: categories
      //             .map(
      //               (element) => CategoryViewModel(
      //                 data: element,
      //                 isSelected: false,
      //               ),
      //             )
      //             .toList(),
      //         categoryTypeId: category.categoryType.id,
      //         storeId: null,
      //       ),
      //     );
      //
      //     final resultIsNotNull = result != null;
      //
      //     if (resultIsNotNull) {
      //       final newCategory = result[AppRouterKeys.category] as Category?;
      //
      //       if (category.id == newCategory?.id) {
      //         return;
      //       }
      //
      //       final controller = ref.read(
      //         productsControllerProvider.notifier,
      //       );
      //       controller.updateCategory(
      //         category: newCategory,
      //       );
      //       controller.refresh(
      //         onFailure: (
      //           String message,
      //           DialogTypeEnum dialogTypeEnum,
      //         ) async {
      //           await context.showAlertDialog(
      //             message: message,
      //             dialogTypeEnum: dialogTypeEnum,
      //           );
      //         },
      //       );
      //     }
      //   },
      // ),
      suffixTextFiled: AppIconWidget(
        iconData: isShowMap ? Icons.menu : Icons.map_outlined,
        color: isDarkMode ? context.theme.colorScheme.onPrimary : context.theme.colorScheme.primary,
        onTap: () {
          controller.toggleIsShowMap();
        },
      ),
      onSearch: (
        String? text,
      ) {
        final controller = ref.read(
          productsControllerProvider.notifier,
        );
        controller.search(
          value: text,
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
}