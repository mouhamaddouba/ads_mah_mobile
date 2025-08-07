class FieldsItemDto {
  final String id;
  final String key;
  final String? name;
  final String type;

  const FieldsItemDto({
    required this.id,
    required this.key,
    required this.name,
    required this.type,
  });

  factory FieldsItemDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return FieldsItemDto(
      id: json['id'],
      key: json['key'],
      name: json['name'],
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'key': key,
      'name': name,
      'type': type,
    };
  }
}
