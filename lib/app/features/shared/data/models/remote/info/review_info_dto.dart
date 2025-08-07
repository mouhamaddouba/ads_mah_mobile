class ReviewInfoDto {
  final int reviewsCount;
  final double averageRating;

  ReviewInfoDto({
    required this.reviewsCount,
    required this.averageRating,
  });

  factory ReviewInfoDto.defaultObj() => ReviewInfoDto(
        reviewsCount: 0,
        averageRating: 0.0,
      );

  factory ReviewInfoDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      ReviewInfoDto(
        reviewsCount: json['reviewsCount'] ?? 0,
        averageRating: json['averageRating'] == null
            ? 0.0
            : double.parse(
                json['averageRating'].toString(),
              ),
      );

  Map<String, dynamic> toJson() => {
        'reviewsCount': reviewsCount,
        'averageRating': averageRating,
      };
}
