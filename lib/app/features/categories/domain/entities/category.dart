import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/categories/core/values/enums/category_spec_type_enum.dart';

import 'category_spec.dart';
import 'selectable_category_spec_value.dart';

class Category {
  final int? id;
  final String? title;
  final String? imageUrl;
  final int? hierarchyRank;
  final Category? parent;
  final List<Category>? children;
  final List<CategorySpec>? specs;

  static const chooseCategoryObjId = -2;

  const Category({
    this.id,
    this.title,
    this.imageUrl,
    this.hierarchyRank,
    this.parent,
    this.children,
    this.specs,
  });

  bool isRequiredCategorySpecsInputted({
    required Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue,
    required Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValues,
    required Map<int, String> quantitativeCategorySpecIdToValue,
  }) {
    if (specs == null || specs!.isEmpty) {
      return true;
    }

    for (final spec in specs!) {
      if (!spec.isRequired!) {
        continue;
      }

      final isInputted = switch (spec.type) {
        CategorySpecTypeEnum.selectable => selectableCategorySpecIdToValue[spec.id] != null,
        CategorySpecTypeEnum.multiple => multipleCategorySpecIdToValues[spec.id]?.isNotEmpty ?? false,
        CategorySpecTypeEnum.quantitative => quantitativeCategorySpecIdToValue[spec.id] != null,
      };

      if (!isInputted) {
        return false;
      }
    }

    return true;
  }

  const Category.defaultObj()
      : this(
          id: -1,
          title: '',
          imageUrl: '',
          hierarchyRank: -1,
          parent: null,
          children: const [],
          specs: const [],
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
    final parent = () {
      final parentCategoryMap = json['parentCategory'] as Map<String, dynamic>?;
      if (parentCategoryMap != null) {
        return Category.fromJson(
          parentCategoryMap,
        );
      }

      if ((json['parentCategoryId'] as int?) != null) {
        return Category(
          id: json['parentCategoryId'] as int,
          hierarchyRank: json['hierarchyRank'] == null ? null : (json['hierarchyRank'] as int) - 1,
        );
      }
    }();

    final childrenMaps = (json['descendantCategories'] as List?)?.cast<Map<String, dynamic>>();
    List<Category>? children;
    if (childrenMaps != null && childrenMaps.isNotEmpty) {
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
    if (specsMaps != null && specsMaps.isNotEmpty) {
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
      id: json['id'] as int?,
      title: json['title'] as String?,
      imageUrl: (json['imageUrl'] as String?) == null
          ? null
          : '${AppUrls.serverUrl}/storage/${json['imageUrl'] as String}',
      hierarchyRank: json['hierarchyRank'] as int?,
      parent: parent,
      children: children,
      specs: specs,
    );
  }

  Category copyWith({
    int? id,
    String? title,
    String? imageUrl,
    int? hierarchyRank,
    Category? parent,
    List<Category>? children,
    List<CategorySpec>? specs,
  }) {
    return Category(
      id: id ?? this.id,
      title: title ?? this.title,
      imageUrl: imageUrl ?? this.imageUrl,
      hierarchyRank: hierarchyRank ?? this.hierarchyRank,
      parent: parent ?? this.parent,
      children: children ?? this.children,
      specs: specs ?? this.specs,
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

    return 'Category($id $title)';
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