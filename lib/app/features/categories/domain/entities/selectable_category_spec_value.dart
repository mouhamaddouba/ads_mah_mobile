class SelectableCategorySpecValue {
  final int? id;
  final String? value;
  final String? parentDependencySelectableCategorySpecValue;

  static const chooseSelectableCategorySpecValueObjId = -1;

  const SelectableCategorySpecValue({
    this.id,
    this.value,
    this.parentDependencySelectableCategorySpecValue,
  });

  const SelectableCategorySpecValue.defaultObj()
      : this(
          id: -1,
          value: '',
          parentDependencySelectableCategorySpecValue: '',
        );

  factory SelectableCategorySpecValue.chooseSelectableCategorySpecValueObj({
    required String title,
  }) =>
      SelectableCategorySpecValue(
        id: chooseSelectableCategorySpecValueObjId,
        value: title,
      );

  factory SelectableCategorySpecValue.fromJson(
    Map<String, dynamic> json,
  ) =>
      SelectableCategorySpecValue(
        id: json['id'] as int?,
        value: json['value'] as String?,
        parentDependencySelectableCategorySpecValue: json['dependentSpecValue'] as String?,
      );

  @override
  String toString() {
    return 'SelectableCategorySpecValue($id $value)';
  }

  @override
  bool operator ==(
    Object other,
  ) =>
      identical(
        this,
        other,
      ) ||
      other is SelectableCategorySpecValue && id == other.id;

  @override
  int get hashCode => id.hashCode;
}