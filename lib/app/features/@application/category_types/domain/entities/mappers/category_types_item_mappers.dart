import '../../../data/models/remote/category_types_item_dto.dart';
import '../category_types_item.dart';

extension CategoryTypesItemDtoExtensions on CategoryTypesItemDto {
  CategoryTypesItem get toDomain => CategoryTypesItem(
        id: id,
        uniqueName: uniqueName,
        name: name,
      );
}

extension CategoryTypesItemDtoListExtensions on List<CategoryTypesItemDto> {
  List<CategoryTypesItem> get toDomainList => map(
        (item) => item.toDomain,
      ).toList();
}
