import 'category_spec.dart';

class Category {
  final int id;
  final String? title;
  final int hierarchyRank;
  final Category? parent;
  final List<Category>? children;
  final List<CategorySpec>? specs;

  static const chooseCategoryObjId = -1;

  const Category({
    required this.id,
    this.title,
    required this.hierarchyRank,
    this.parent,
    this.children,
    this.specs,
  });

  factory Category.defaultObj() => Category(
        id: 0,
        hierarchyRank: 0,
      );

  factory Category.chooseCategoryObj({
    required int hierarchyRank,
    required String title,
  }) =>
      Category(
        id: chooseCategoryObjId,
        hierarchyRank: hierarchyRank,
        title: title,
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
      hierarchyRank: json['hierarchyRank'] == null ? -1 : json['hierarchyRank'] as int,
      parent: (json['parentCategoryId'] as int?) == null
          ? null
          : Category(
              id: json['parentCategoryId'] as int,
              hierarchyRank: json['hierarchyRank'] == null ? -1 : (json['hierarchyRank'] as int) - 1,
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

  @override
  String toString() {
    // return 'Category: id: $id title: $title hierarchyRank: $hierarchyRank parent: ${parent?.id} children: ${children?.map(
    //   (
    //     Category child,
    //   ) =>
    //       '${child.id}',
    // )} specs: ${specs?.map(
    //       (
    //       CategorySpec spec,
    //       ) =>
    //   '${spec.id}',
    // )}';

    return 'Category: $title';
  }

  @override
  bool operator ==(
    Object other,
  ) =>
      identical(
        this,
        other,
      ) ||
      other is Category && id == other.id;

  @override
  int get hashCode => id.hashCode;
}