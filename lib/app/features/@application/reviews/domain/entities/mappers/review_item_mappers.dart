import '../../../data/models/remote/reviews_item_dto.dart';
import '../review_item.dart';

extension ReviewsItemDtoExtensions on ReviewsItemDto {
  ReviewsItem get toDomain => ReviewsItem(
        id: id,
        name: name,
      );
}

extension ReviewsItemExtensions on ReviewsItem {
  ReviewsItemDto get toDto => ReviewsItemDto(
        id: id,
        name: name,
      );
}

extension ListReviewsItemDtoExtensions on List<ReviewsItemDto> {
  List<ReviewsItem> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}

extension ListReviewsItemItemExtensions on List<ReviewsItem> {
  List<ReviewsItemDto> get toDtoList => map(
        (element) => element.toDto,
      ).toList();
}
