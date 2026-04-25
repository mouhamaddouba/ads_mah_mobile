import 'package:flutter/material.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';

import 'reviews_content.dart';
import 'providers/reviews_controller_provider.dart';
import 'widgets/views/reviews_app_bar_view.dart';

class ReviewsPage extends ConsumerStatefulWidget {
  final String title;
  final String type;
  final String? orderId;
  final String? storeId;
  final String? productId;
  final String? productVariationId;
  final String? deliveryUserId;
  final bool onlyMine;

  const ReviewsPage({
    super.key,
    required this.title,
    required this.type,
    required this.orderId,
    required this.storeId,
    required this.productId,
    required this.productVariationId,
    required this.deliveryUserId,
    required this.onlyMine,
  });

  @override
  ConsumerState<ReviewsPage> createState() => _ReviewsPageState();
}

class _ReviewsPageState extends ConsumerState<ReviewsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          reviewsControllerProvider.notifier,
        );
        controller.afterViewReady(
          title: widget.title,
          type: widget.type,
          orderId: widget.orderId,
          storeId: widget.storeId,
          productId: widget.productId,
          productVariationId: widget.productVariationId,
          deliveryUserId: widget.deliveryUserId,
          onlyMine: widget.onlyMine,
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
    return AppBasePage(
      appBar: ReviewsAppBarView(),
      content: ReviewsContent(),
      withHorizontalPadding: false,
    );
  }
}
