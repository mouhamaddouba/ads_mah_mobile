import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/review_info.dart';

class ReviewsDelete {
  final ReviewInfo reviewInfo;

  ReviewsDelete({
    required this.reviewInfo,
  });

  factory ReviewsDelete.defaultObj() => ReviewsDelete(
        reviewInfo: ReviewInfo.defaultObj(),
      );

  ReviewsDelete copyWith({
    ReviewInfo? reviewInfo,
  }) {
    return ReviewsDelete(
      reviewInfo: reviewInfo ?? this.reviewInfo,
    );
  }
}
