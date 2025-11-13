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
  }) {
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
          (GraphQLField f) => f.path.isEmpty,
        )
        .map(
          (
            GraphQLField f,
          ) =>
              f.name,
        )
        .toList();

    final children = grouped.entries.map(
      (
        MapEntry<String, List<GraphQLField>> entry,
      ) {
        final childSet = buildSelectionSet(
          fields: entry.value,
        );
        return '${entry.key} { $childSet }';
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