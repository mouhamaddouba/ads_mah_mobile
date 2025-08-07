class CategoryTypesItem {
  final String id;
  final String? uniqueName;
  final String? name;

  const CategoryTypesItem({
    required this.id,
    required this.uniqueName,
    required this.name,
  });

  factory CategoryTypesItem.defaultObj() => CategoryTypesItem(
        id: '',
        uniqueName: null,
        name: null,
      );

  CategoryTypesItem copyWith({
    String? id,
    String? uniqueName,
    String? name,
  }) {
    return CategoryTypesItem(
      id: id ?? this.id,
      uniqueName: uniqueName ?? this.uniqueName,
      name: name ?? this.name,
    );
  }
}
