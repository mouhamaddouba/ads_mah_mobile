import 'package:ads_mah_mobile/app/features/shared/data/models/remote/info/review_info_dto.dart';

class ReviewsDeleteResponseDto {
  final ReviewInfoDto reviewInfo;

  const ReviewsDeleteResponseDto({
    required this.reviewInfo,
  });

  factory ReviewsDeleteResponseDto.defaultObj() => ReviewsDeleteResponseDto(
        reviewInfo: ReviewInfoDto.defaultObj(),
      );

  factory ReviewsDeleteResponseDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return ReviewsDeleteResponseDto(
      reviewInfo: json['reviewInfo'] == null
          ? ReviewInfoDto.defaultObj()
          : ReviewInfoDto.fromJson(
              json['reviewInfo'],
            ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'reviewInfo': reviewInfo.toJson(),
    };
  }
}
