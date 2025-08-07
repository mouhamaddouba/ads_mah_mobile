import '../../../data/models/remote/product_variation_fields_item_dto.dart';
import '../product_variation_fields_item.dart';

extension ProductVariationFieldsItemDtoExtensions on ProductVariationFieldsItemDto {
  ProductVariationFieldsItem get toDomain => ProductVariationFieldsItem(
        id: id,
        value: value,
        fieldId: fieldId,
      );
}

extension ProductVariationFieldsItemExtensions on ProductVariationFieldsItem {
  ProductVariationFieldsItemDto get toDto => ProductVariationFieldsItemDto(
        id: id,
        value: value,
        fieldId: fieldId,
      );
}

extension ProductVariationFieldsItemDtoListExtensions on List<ProductVariationFieldsItemDto> {
  List<ProductVariationFieldsItem> get toDomainList => map(
        (item) => item.toDomain,
      ).toList();
}

extension ProductVariationFieldsItemListExtensions on List<ProductVariationFieldsItem> {
  List<ProductVariationFieldsItemDto> get toDtoList => map(
        (item) => item.toDto,
      ).toList();
}
