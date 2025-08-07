class ProductVariationFieldsItemDto {
  final String id;
  final String value;
  final String fieldId;

  const ProductVariationFieldsItemDto({
    required this.id,
    required this.value,
    required this.fieldId,
  });

  factory ProductVariationFieldsItemDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProductVariationFieldsItemDto(
      id: json['id'],
      value: json['value'],
      fieldId: json['fieldId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'value': value,
      'fieldId': fieldId,
    };
  }
}
