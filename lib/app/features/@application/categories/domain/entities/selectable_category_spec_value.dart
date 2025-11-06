class SelectableCategorySpecValue {
  final int id;
  final String value;
  final String? dependantOnSelectableCategorySpecValue;

  const SelectableCategorySpecValue({
    required this.id,
    required this.value,
    this.dependantOnSelectableCategorySpecValue,
  });

  factory SelectableCategorySpecValue.chooseSelectableCategorySpecValue({
    required String title,
  }) =>
      SelectableCategorySpecValue(
        id: -1,
        value: title,
      );

  factory SelectableCategorySpecValue.fromJson(
    Map<String, dynamic> json,
  ) =>
      SelectableCategorySpecValue(
        id: json['id'] as int,
        value: json['value'] as String,
        dependantOnSelectableCategorySpecValue: json['dependentSpecValue'] as String?,
      );

  @override
  String toString() {
    return 'SelectableCategorySpecValue: $value';
  }
}