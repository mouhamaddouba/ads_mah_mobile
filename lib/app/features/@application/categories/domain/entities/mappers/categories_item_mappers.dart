import '../../../data/models/remote/categories_item_dto.dart';
import '../categories_item.dart';

extension CategoriesItemDtoExtensions on CategoriesItemDto {
  CategoriesItem get toDomain => CategoriesItem(
        id: id,
        uniqueName: uniqueName,
        level: level,
        name: name,
      );
}

extension CategoriesItemDtoListExtensions on List<CategoriesItemDto> {
  List<CategoriesItem> get toDomainList => map(
        (item) => item.toDomain,
      ).toList();
}
