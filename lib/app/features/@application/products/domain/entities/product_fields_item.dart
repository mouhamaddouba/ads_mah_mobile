import 'package:ads_mah_mobile/app/features/@application/fields/domain/entities/fields_item.dart';

class ProductFieldsItem {
  final String id;
  final String? value;
  final List<String>? values;
  final String fieldId;
  final FieldsItem field;

  const ProductFieldsItem({
    required this.id,
    required this.value,
    required this.values,
    required this.fieldId,
    required this.field,
  });

  factory ProductFieldsItem.defaultObj() => ProductFieldsItem(
        id: '',
        value: null,
        values: [],
        fieldId: '',
        field: FieldsItem.defaultObj(),
      );

  // CopyWith method
  ProductFieldsItem copyWith({
    String? id,
    String? value,
    List<String>? values,
    String? fieldId,
    FieldsItem? field,
  }) {
    return ProductFieldsItem(
      id: id ?? this.id,
      value: value ?? this.value,
      values: values ?? this.values,
      fieldId: fieldId ?? this.fieldId,
      field: field ?? this.field,
    );
  }
}
