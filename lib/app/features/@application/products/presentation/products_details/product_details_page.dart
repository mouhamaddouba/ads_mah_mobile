import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'product_details_content.dart';
import 'providers/product_details_controller_provider.dart';

class ProductDetailsPage extends ConsumerStatefulWidget {
  final String id;

  const ProductDetailsPage({
    super.key,
    required this.id,
  });

  @override
  ConsumerState<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends ConsumerState<ProductDetailsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          productDetailsControllerProvider.notifier,
        );
        controller.afterViewReady(
          id: widget.id,
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              icon: AppIconWidget(
                iconData: Icons.wifi_off_rounded,
                color: AppColors.red01,
              ),
              message: context.localization.noInternet,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                context.pop();
                context.pop();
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
    return AppBasePage(
      content: ProductDetailsContent(),
      withHorizontalPadding: false,
      overlapSystemBars: true,
    );
  }
}
