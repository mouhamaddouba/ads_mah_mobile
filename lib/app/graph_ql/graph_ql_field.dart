class GraphQLField {
  final String name;

  // path from root to this field, e.g. ["descendantCategories", "categorySpecs"]
  final List<String> path;

  const GraphQLField({
    required this.name,
    this.path = const [],
  });

  static String buildSelectionSet({
    required List<GraphQLField> fields,
    int indentLevel = 2, // Because we already have some indentation
  }) {
    final indent = '  ' * indentLevel;
    final nextIndentLevel = indentLevel + 1;

    final grouped = <String, List<GraphQLField>>{};

    for (final field in fields) {
      if (field.path.isEmpty) {
        continue;
      }

      final head = field.path.first;
      final tail = field.path
          .skip(
            1,
          )
          .toList();

      grouped
          .putIfAbsent(
            head,
            () => [],
          )
          .add(
            GraphQLField(
              name: field.name,
              path: tail,
            ),
          );
    }

    final topLevelFields = fields
        .where(
          (
            GraphQLField f,
          ) =>
              f.path.isEmpty,
        )
        .map(
          (
            GraphQLField f,
          ) =>
              '$indent${f.name}',
        )
        .toList();

    final children = grouped.entries.map(
      (
        MapEntry<String, List<GraphQLField>> entry,
      ) {
        final nested = buildSelectionSet(
          fields: entry.value,
          indentLevel: nextIndentLevel,
        );

        return '''
$indent${entry.key} {
$nested
$indent}''';
      },
    ).toList();

    return [
      ...topLevelFields,
      ...children,
    ].join(
      '\n',
    );
  }
}