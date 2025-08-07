import '../../../../data/models/remote/info/review_info_dto.dart';
import '../../info/review_info.dart';

extension ReviewInfoDtoExtensions on ReviewInfoDto {
  ReviewInfo get toDomain => ReviewInfo(
        reviewsCount: reviewsCount,
        averageRating: averageRating,
      );
}

extension ReviewInfoExtensions on ReviewInfo {
  ReviewInfoDto get toDto => ReviewInfoDto(
        reviewsCount: reviewsCount,
        averageRating: averageRating,
      );
}

extension ReviewInfoDtoListExtensions on List<ReviewInfoDto> {
  List<ReviewInfo> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}

extension ReviewInfoListExtensions on List<ReviewInfo> {
  List<ReviewInfoDto> get toDomainList => map(
        (element) => element.toDto,
      ).toList();

  List<ReviewInfoDto> get toDtoList => map(
        (element) => element.toDto,
      ).toList();
}
