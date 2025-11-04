class CategorySpecSelectableValue {
  final int id;
  final String value;

  const CategorySpecSelectableValue({
    required this.id,
    required this.value,
  });

  factory CategorySpecSelectableValue.fromJson(
    Map<String, dynamic> json,
  ) =>
      CategorySpecSelectableValue(
        id: json['id'] as int,
        value: json['value'] as String,
      );
}