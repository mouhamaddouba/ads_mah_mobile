class FieldsItem {
  final String id;
  final String key;
  final String? name;
  final String type;

  const FieldsItem({
    required this.id,
    required this.key,
    required this.name,
    required this.type,
  });

  factory FieldsItem.defaultObj() => FieldsItem(
        id: '',
        key: '',
        name: null,
        type: '',
      );

  FieldsItem copyWith({
    String? id,
    String? key,
    String? name,
    String? type,
  }) {
    return FieldsItem(
      id: id ?? this.id,
      key: key ?? this.key,
      name: name ?? this.name,
      type: type ?? this.type,
    );
  }
}
