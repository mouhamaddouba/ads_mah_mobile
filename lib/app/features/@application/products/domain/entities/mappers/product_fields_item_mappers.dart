import 'package:ads_mah_mobile/app/features/@application/fields/domain/entities/mappers/fields_item_mappers.dart';

import '../../../data/models/remote/product_fields_item_dto.dart';
import '../product_fields_item.dart';

extension ProductFieldsItemDtoExtensions on ProductFieldsItemDto {
  ProductFieldsItem get toDomain => ProductFieldsItem(
        id: id,
        value: value,
        values: values,
        fieldId: fieldId,
        field: field.toDomain,
      );
}

extension ProductFieldsItemDtoListExtensions on List<ProductFieldsItemDto> {
  List<ProductFieldsItem> get toDomainList => map(
        (item) => item.toDomain,
      ).toList();
}
