import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/review_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_stars_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../providers/review index_provider.dart';
import '../../providers/reviews_controller_provider.dart';

class ReviewRatingWidget extends ConsumerWidget {
  const ReviewRatingWidget({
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

    final index = ref.watch(
      reviewIndexProvider,
    );

    final review = viewModels[index].data;
    final rating = review.rating;

    return AppStarsWidget(
      reviewInfo: ReviewInfo.defaultObj().copyWith(
        averageRating: rating,
      ),
      isEnabled: false,
      withAverageRating: true,
      withRatingCount: false,
      onChanged: (
        double value,
      ) {},
    );
  }
}
