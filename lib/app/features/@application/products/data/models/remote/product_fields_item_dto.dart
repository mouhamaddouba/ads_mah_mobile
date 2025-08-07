import '../../../../fields/data/models/remote/fields_item_dto.dart';

class ProductFieldsItemDto {
  final String id;
  final String? value;
  final List<String>? values;
  final String fieldId;
  final FieldsItemDto field;

  const ProductFieldsItemDto({
    required this.id,
    required this.value,
    required this.values,
    required this.fieldId,
    required this.field,
  });

  factory ProductFieldsItemDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProductFieldsItemDto(
      id: json['id'],
      value: json['value'],
      values: json['values'] == null
          ? null
          : (json['values'] as List<dynamic>)
              .map(
                (element) => element.toString(),
              )
              .toList(),
      fieldId: json['fieldId'],
      field: FieldsItemDto.fromJson(
        json['field'],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'value': value,
      'values': values,
      'fieldId': fieldId,
      'field': field.toJson(),
    };
  }
}
