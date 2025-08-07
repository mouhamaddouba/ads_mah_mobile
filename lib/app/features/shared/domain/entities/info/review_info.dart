
class ReviewInfo {
  final int reviewsCount;
  final double averageRating;

  ReviewInfo({
    required this.reviewsCount,
    required this.averageRating,
  });

  factory ReviewInfo.defaultObj() => ReviewInfo(
        reviewsCount: 0,
        averageRating: 0.0,
      );

  factory ReviewInfo.fromJson(
    Map<String, dynamic> json,
  ) =>
      ReviewInfo(
        reviewsCount: json['reviewsCount'],
        averageRating: json['averageRating'],
      );

  Map<String, dynamic> toJson() => {
        'reviewsCount': reviewsCount,
        'averageRating': averageRating,
      };

  ReviewInfo copyWith({
    int? reviewsCount,
    double? averageRating,
  }) =>
      ReviewInfo(
        reviewsCount: reviewsCount ?? this.reviewsCount,
        averageRating: averageRating ?? this.averageRating,
      );
}
