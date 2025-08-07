import 'package:ads_mah_mobile/app/features/shared/domain/entities/mappers/info/phone_review_info_mappers.dart';
import '../../../data/models/remote/response/reviews_delete_response_dto.dart';
import '../reviews_delete.dart';

extension ReviewsDeleteResponseDtoExtensions on ReviewsDeleteResponseDto {
  ReviewsDelete get toDomain => ReviewsDelete(
        reviewInfo: reviewInfo.toDomain,
      );
}
