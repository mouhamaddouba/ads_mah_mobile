import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'products_content.dart';
import 'providers/products_controller_provider.dart';
import 'widgets/views/products_app_bar_view.dart';

class ProductsPage extends ConsumerStatefulWidget {
  final bool? withAppBar;
  final bool? isFavorite;

  const ProductsPage({
    super.key,
    required this.withAppBar,
    required this.isFavorite,
  });

  @override
  ConsumerState<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends ConsumerState<ProductsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          productsControllerProvider.notifier,
        );
        controller.afterViewReady(
          withAppBar: widget.withAppBar ?? true,
          isFavorite: widget.isFavorite,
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
    final isShowMap = ref.watch(
      productsControllerProvider.select(
        (value) => value.isShowMap,
      ),
    );

    final appBarPadding = isShowMap ? AppDimensions.marginOrPadding40 : AppDimensions.zero;

    final appBar = Padding(
      padding: EdgeInsets.only(
        top: appBarPadding,
      ),
      child: ProductsAppBarView(),
    );

    return AppBasePage(
      appBar: widget.withAppBar == true ? appBar : null,
      content: ProductsContent(),
      withHorizontalPadding: false,
      overlapSystemBars: !isShowMap ? false : true,
    );
  }
}
