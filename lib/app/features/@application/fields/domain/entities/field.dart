class Field {
  final String id;

  const Field({
    required this.id,
  });

  factory Field.defaultObj() => Field(
        id: '',
      );

  Field copyWith({
    String? id,
  }) {
    return Field(
      id: id ?? this.id,
    );
  }
}
