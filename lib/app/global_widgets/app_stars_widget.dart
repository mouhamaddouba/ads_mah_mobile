import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/review_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class AppStarsWidget extends StatelessWidget {
  final ReviewInfo reviewInfo;
  final int itemCount;
  final double itemSize;
  final bool isEnabled;
  final bool withAverageRating;
  final bool withRatingCount;
  final Color? textColor;
  final void Function(
    double value,
  ) onChanged;

  const AppStarsWidget({
    super.key,
    required this.reviewInfo,
    this.itemCount = 5,
    this.itemSize = AppDimensions.iconSize20,
    required this.isEnabled,
    required this.withAverageRating,
    required this.withRatingCount,
    this.textColor,
    required this.onChanged,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final ratingCount = reviewInfo.reviewsCount.toString();
    final averageRating = reviewInfo.averageRating.toString();

    return Row(
      mainAxisAlignment: isEnabled ? MainAxisAlignment.center : MainAxisAlignment.start,
      children: [
        RatingBar.builder(
          initialRating: reviewInfo.averageRating,
          minRating: 1,
          itemSize: itemSize,
          direction: Axis.horizontal,
          allowHalfRating: true,
          itemCount: itemCount,
          ignoreGestures: !isEnabled,
          itemBuilder: (
            BuildContext context,
            _,
          ) =>
              Icon(
            Icons.star,
            color: context.theme.colorScheme.primary,
          ),
          onRatingUpdate: (
            double rating,
          ) {
            onChanged.call(
              rating,
            );
          },
        ),

        // Average
        if (withAverageRating)
          AppTextWidget(
            averageRating,
            textColor: textColor,
            fontWeight: FontWeight.w700,
          ).addMargin(
            start: AppDimensions.marginOrPadding04,
            end: AppDimensions.marginOrPadding04,
          ),

        // RatingCount
        if (withRatingCount && reviewInfo.reviewsCount != 0)
          AppTextWidget(
            '($ratingCount ${context.localization.theRatings})',
            textColor: textColor,
          ),
      ],
    );
  }
}
