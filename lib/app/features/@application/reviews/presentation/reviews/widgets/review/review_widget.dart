import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:ads_mah_mobile/app/features/@application/reviews/presentation/reviews/widgets/review/review_rating_and_date_widget.dart';
import 'package:ads_mah_mobile/app/features/generic/general_operations_sheet/general_operations_sheet_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/review index_provider.dart';
import '../../providers/reviews_controller_provider.dart';
import '../../view_models/review_view_model.dart';
import 'review_comment_widget.dart';
import 'review_user_info_widget.dart';

class ReviewWidget extends ConsumerWidget {
  const ReviewWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      reviewsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final viewModels = ref.watch(
      reviewsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.watch(
      reviewIndexProvider,
    );

    final viewModel = viewModels[index];

    final review = viewModels[index].data;
    final canDelete = viewModels[index].canDelete;
    final createdAt = review.createdAt.toString().toDate(
          formatType: DateTimeTypeEnum.dateFormat06,
        );

    return AppSkeletonizerWidget(
      isLoading: isLoading,
      child: AppContainerWidget(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User info
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // UserInfo
                Expanded(
                  child: ReviewUserInfoWidget(),
                ),

                if (canDelete)
                  AppIconWidget(
                    iconData: Icons.more_vert_rounded,
                    onTap: () {
                      _delete(
                        context: context,
                        ref: ref,
                        viewModel: viewModel,
                      );
                    },
                  ),
              ],
            ),

            // Space
            Gap(
              AppDimensions.marginOrPadding04,
            ),

            // Rating and date
            Row(
              children: [
                Expanded(
                  child: ReviewRatingWidget(),
                ),

                // Date
                AppTextWidget(
                  createdAt,
                  maxLines: 1,
                ),
              ],
            ),

            // Comment
            ReviewCommentWidget(),
          ],
        ),
      ),
    );
  }

  Future<void> _delete({
    required BuildContext context,
    required WidgetRef ref,
    required ReviewViewModel viewModel,
  }) async {
    final result = await context.showAppModalBottomSheet(
      isScrollControlled: false,
      widget: GeneralOperationSheetView(
        withDelete: true,
        onDelete: () async {
          context.pop();

          await context.showAlertDialog(
            message: context.localization.thisReviewWillBePermanentlyDeletedAreYouSure,
            dialogTypeEnum: DialogTypeEnum.danger,
            textOk: context.localization.delete,
            onCancel: () {
              context.pop();
            },
            onOk: () async {
              context.pop();

              final controller = ref.read(
                reviewsControllerProvider.notifier,
              );
              controller.delete(
                id: viewModel.data.id,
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
                  controller.refresh(
                    onFailure: (
                      message,
                      dialogTypeEnum,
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
            },
          );
        },
      ),
    );
  }
}
