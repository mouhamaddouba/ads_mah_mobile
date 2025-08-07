import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'widgets/views/review_sheet_comment_view.dart';
import 'widgets/views/review_sheet_image_view.dart';
import 'widgets/views/review_sheet_question_view.dart';
import 'widgets/views/review_sheet_rating_view.dart';
import 'widgets/views/review_sheet_submit_view.dart';

class ReviewSheetContent extends ConsumerWidget {
  final Function(
    String message,
  ) onSuccess;

  const ReviewSheetContent({
    super.key,
    required this.onSuccess,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: AppDimensions.marginOrPadding20,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: AppDimensions.marginOrPadding20,
            children: [
              // Space
              Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Image
              ReviewSheetImageView(),

              // Question
              ReviewSheetQuestionView(),

              // Rating
              ReviewSheetRatingView(),

              // Comment
              ReviewSheetCommentView(),
            ],
          ),

          // Submit
          ReviewSheetSubmitView(
            onSuccess: onSuccess,
          ),
        ],
      ),
    );
  }
}
