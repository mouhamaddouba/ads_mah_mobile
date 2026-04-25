import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../providers/product_index_provider.dart';
import '../../providers/products_controller_provider.dart';
import '../../view_models/product_get_all_view_model.dart';
import '../product_widget/product_widget.dart';

class ProductsListViewHorizontalView extends HookConsumerWidget {
  const ProductsListViewHorizontalView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isPaging = ref.watch(
      productsControllerProvider.select(
        (value) => value.isPaging,
      ),
    );

    final viewModels = ref.watch(
      productsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    if (viewModels.isEmpty) {
      return AppNoDataFoundWidget(
        onRefresh: () {
          final controller = ref.read(
            productsControllerProvider.notifier,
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

    final paging = ref.watch(
      productsControllerProvider.select(
        (value) => value.paging,
      ),
    );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: AlwaysScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(
          AppDimensions.marginOrPadding10,
        ),
        child: Wrap(
          alignment: WrapAlignment.start,
          runAlignment: WrapAlignment.start,
          spacing: AppDimensions.marginOrPadding10,
          runSpacing: AppDimensions.marginOrPadding10,
          direction: Axis.horizontal,
          verticalDirection: VerticalDirection.down,
          children: viewModels.mapIndexed(
            (
              int index,
              ProductGetAllViewModel contentType,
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

              if (paging.nextPage == -1 && index == viewModels.length) {
                return Center(
                  child: AppTextWidget(
                    context.localization.noMoreData,
                    textColor: context.theme.textTheme.labelMedium!.color,
                  ),
                );
              }

              return ProviderScope(
                overrides: [
                  productIndexProvider.overrideWithValue(
                    index,
                  ),
                ],
                child: const ProductWidget(),
              );
            },
          ).toList(),
        ),
      ),
    );
  }
}
