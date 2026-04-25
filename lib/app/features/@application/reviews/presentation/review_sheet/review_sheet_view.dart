import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';

import 'providers/review_sheet_controller_provider.dart';
import 'review_sheet_content.dart';
import 'widgets/views/review_sheet_header_view.dart';

class ReviewSheetView extends ConsumerStatefulWidget {
  final String type;
  final String orderId;
  final String? storeId;
  final String? productId;
  final String? productVariationId;
  final String? deliveryUserId;
  final String? name;
  final Media? image;
  final Function(
    String message,
  ) onSuccess;

  const ReviewSheetView({
    super.key,
    required this.type,
    required this.orderId,
    required this.storeId,
    required this.productId,
    required this.productVariationId,
    required this.deliveryUserId,
    required this.name,
    required this.image,
    required this.onSuccess,
  });

  @override
  ConsumerState<ReviewSheetView> createState() => _ReviewSheetViewState();
}

class _ReviewSheetViewState extends ConsumerState<ReviewSheetView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          reviewSheetControllerProvider.notifier,
        );
        controller.afterViewReady(
          type: widget.type,
          orderId: widget.orderId,
          storeId: widget.storeId,
          productId: widget.productId,
          productVariationId: widget.productVariationId,
          deliveryUserId: widget.deliveryUserId,
          name: widget.name,
          image: widget.image,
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
    return AppBottomSheetTemplateWidget(
      // header: const ReviewSheetHeaderView(),
      content: ReviewSheetContent(
        onSuccess: widget.onSuccess,
      ),
    );
  }
}
