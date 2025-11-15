import '../../core/values/enums/category_spec_type_enum.dart';
import 'quantitative_category_spec.dart';
import 'selectable_category_spec.dart';

abstract class CategorySpec {
  final int id;
  final String? title;
  final bool featuredAsChildCategory;
  final bool isAbleToSpecifyWhenAdIsDemand;
  final bool isRequired;

  CategorySpecTypeEnum get type;

  const CategorySpec({
    required this.id,
    this.title,
    required this.featuredAsChildCategory,
    this.isAbleToSpecifyWhenAdIsDemand = true,
    this.isRequired = false,
  });

  factory CategorySpec.fromJson(
    Map<String, dynamic> json,
  ) {
    final type = CategorySpecTypeEnum.values.firstWhere(
      (
        element,
      ) =>
          element.key == json['valueType'] as String,
    );

    return switch (type) {
      CategorySpecTypeEnum.selectable => SelectableCategorySpec.fromJson(
          json: json,
          isMultiple: false,
        ),
      CategorySpecTypeEnum.multiple => SelectableCategorySpec.fromJson(
          json: json,
          isMultiple: true,
        ),
      CategorySpecTypeEnum.quantitative => QuantitativeCategorySpec.fromJson(
          json,
        ),
    };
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

    return 'CategorySpec: $title';
  }

  @override
  bool operator ==(
    Object other,
  ) =>
      identical(
        this,
        other,
      ) ||
      other is CategorySpec && id == other.id;

  @override
  int get hashCode => id.hashCode;
}