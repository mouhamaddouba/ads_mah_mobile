class CategoriesItem {
  final String id;
  final String? uniqueName;
  final int level;
  final String? name;

  const CategoriesItem({
    required this.id,
    required this.uniqueName,
    required this.level,
    required this.name,
  });

  factory CategoriesItem.defaultObj() => CategoriesItem(
        id: '',
        uniqueName: null,
        level: 0,
        name: null,
      );

  CategoriesItem copyWith({
    String? id,
    String? uniqueName,
    int? level,
    String? name,
  }) {
    return CategoriesItem(
      id: id ?? this.id,
      uniqueName: uniqueName ?? this.uniqueName,
      level: level ?? this.level,
      name: name ?? this.name,
    );
  }
}
