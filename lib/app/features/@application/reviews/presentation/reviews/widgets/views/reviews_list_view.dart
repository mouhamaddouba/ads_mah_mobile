import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_refresh_indicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import '../../providers/review index_provider.dart';
import '../../providers/reviews_controller_provider.dart';
import '../review/review_widget.dart';

class ReviewsListView extends ConsumerWidget {
  const ReviewsListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      reviewsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    if (viewModels.isEmpty) {
      return AppNoDataFoundWidget(
        onRefresh: () {
          final controller = ref.read(
            reviewsControllerProvider.notifier,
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

    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        final controller = ref.read(
          reviewsControllerProvider.notifier,
        );
        controller.refresh(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
          },
        );
      },
      child: ListView.separated(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: AppDimensions.marginOrPadding16,
        ),
        shrinkWrap: true,
        itemCount: viewModels.length,
        physics: AlwaysScrollableScrollPhysics(),
        itemBuilder: (
          BuildContext context,
          int index,
        ) {
          return ProviderScope(
            overrides: [
              reviewIndexProvider.overrideWithValue(
                index,
              ),
            ],
            child: ReviewWidget(),
          );
        },
        separatorBuilder: (
          BuildContext context,
          int index,
        ) {
          return Gap(
            AppDimensions.marginOrPadding10,
          );
        },
      ),
    );
  }
}
