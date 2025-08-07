class ProductVariationFieldsItem {
  final String id;
  final String value;
  final String fieldId;

  const ProductVariationFieldsItem({
    required this.id,
    required this.value,
    required this.fieldId,
  });

  factory ProductVariationFieldsItem.defaultObj() => ProductVariationFieldsItem(
        id: '',
        value: '',
        fieldId: '',
      );

  ProductVariationFieldsItem copyWith({
    String? id,
    String? value,
    String? fieldId,
  }) {
    return ProductVariationFieldsItem(
      id: id ?? this.id,
      value: value ?? this.value,
      fieldId: fieldId ?? this.fieldId,
    );
  }
}
