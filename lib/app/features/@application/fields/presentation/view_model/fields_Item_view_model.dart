class FieldsItemViewModel {
  final String? value;
  final List<String>? values;
  final String? name;
  final String type;

  FieldsItemViewModel({
    required this.value,
    required this.values,
    required this.name,
    required this.type,
  });

  FieldsItemViewModel copyWith({
    String? value,
    List<String>? values,
    String? name,
    String? type,
  }) {
    return FieldsItemViewModel(
      value: value ?? this.value,
      values: values ?? this.values,
      name: name ?? this.name,
      type: type ?? this.type,
    );
  }
}
