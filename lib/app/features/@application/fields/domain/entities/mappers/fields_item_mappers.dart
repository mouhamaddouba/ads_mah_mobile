import '../../../data/models/remote/fields_item_dto.dart';
import '../fields_item.dart';

extension FieldsItemDtoExtensions on FieldsItemDto {
  FieldsItem get toDomain => FieldsItem(
        id: id,
        key: key,
        name: name,
        type: type,
      );
}

extension FieldsItemDtoListExtensions on List<FieldsItemDto> {
  List<FieldsItem> get toDomainList => map(
        (item) => item.toDomain,
      ).toList();
}
