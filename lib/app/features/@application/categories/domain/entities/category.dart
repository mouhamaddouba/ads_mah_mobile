import 'category_spec.dart';

class Category {
  final int id;
  final String? title;
  final int? hierarchyRank;
  final Category? parent;
  final List<Category>? children;
  final List<CategorySpec>? specs;

  const Category({
    required this.id,
    this.title,
    this.hierarchyRank,
    this.parent,
    this.children,
    this.specs,
  });

  factory Category.defaultObj() => Category(
        id: 0,
        title: '',
        hierarchyRank: 0,
      );

  factory Category.fromJson(
    Map<String, dynamic> json,
  ) {
    final childrenMaps = (json['descendantCategories'] as List?)?.cast<Map<String, dynamic>>();
    List<Category>? children;
    if (childrenMaps != null) {
      children = childrenMaps.map(
        (
          Map<String, dynamic> childMap,
        ) {
          final child = Category.fromJson(
            childMap,
          );
          return child;
        },
      ).toList();
    }

    final specsMaps = (json['categorySpecs'] as List?)?.cast<Map<String, dynamic>>();
    List<CategorySpec>? specs;
    if (specsMaps != null) {
      specs = specsMaps.map(
        (
          Map<String, dynamic> specMap,
        ) {
          final child = CategorySpec.fromJson(
            specMap,
          );
          return child;
        },
      ).toList();
    }

    return Category(
      id: json['id'] as int,
      title: json['title'] as String?,
      hierarchyRank: json['hierarchyRank'] as int?,
      parent: (json['parentCategoryId'] as int?) == null
          ? null
          : Category(
              id: json['parentCategoryId'] as int,
            ),
      children: children,
      specs: specs,
    );
  }

  Category copyWith({
    int? id,
    String? title,
    int? hierarchyRank,
  }) {
    return Category(
      id: id ?? this.id,
      title: title ?? this.title,
      hierarchyRank: hierarchyRank ?? this.hierarchyRank,
    );
  }
}