import 'category_spec.dart';

class Category {
  final int id;
  final String title;
  final int hierarchyRank;
  final Category? parent;
  final List<Category>? children;
  final List<CategorySpec>? specs;

  const Category({
    required this.id,
    required this.title,
    required this.hierarchyRank,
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
  ) =>
      Category(
        id: json['id'] as int,
        title: json['title'],
        hierarchyRank: json['hierarchyRank'],
      );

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