import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../providers/reviews_service_provider.dart';
import '../../providers/review_sheet_controller_provider.dart';

class ReviewSheetSubmitView extends ConsumerWidget {
  final Function(
    String message,
  ) onSuccess;

  const ReviewSheetSubmitView({
    super.key,
    required this.onSuccess,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final state = ref.watch(
      reviewSheetControllerProvider,
    );

    return Padding(
      padding: const EdgeInsetsDirectional.only(
        bottom: AppDimensions.marginOrPadding16,
      ),
      child: AppButtonWidget(
        text: context.localization.rateNow,
        isGradient: false,
        onPressed: () async {
          final reviewsService = ref.read(
            reviewsServiceProvider,
          );
          reviewsService.upsert(
            id: null,
            type: state.type,
            rating: state.rating,
            comment: state.comment,
            orderId: state.orderId,
            storeId: state.storeId,
            productId: state.productId,
            productVariationId: state.productVariationId,
            deliveryUserId: state.deliveryUserId,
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
            onSuccess: (
              String message,
            ) {
              onSuccess.call(
                message,
              );

              context.pop();

              context.showToast(
                message,
              );
            },
          );
        },
      ),
    );
  }
}
