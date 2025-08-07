import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/@application/category_types/domain/entities/category_types_item.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

import 'categories_item.dart';

class Category {
  final String id;
  final String? uniqueName;
  final int level;
  final String? name;
  final String? description;
  final String? seoMetadata;
  final Media? image;
  final CategoryTypesItem categoryType;
  final CategoriesItem? parent;
  final int children;
  final bool isFavorite;

  const Category({
    required this.id,
    required this.uniqueName,
    required this.level,
    required this.name,
    required this.description,
    required this.seoMetadata,
    required this.image,
    required this.categoryType,
    required this.parent,
    required this.children,
    required this.isFavorite,
  });

  factory Category.defaultObj() => Category(
        id: '',
        uniqueName: '',
        level: 0,
        name: AppConstants.defaultShortString,
        description: AppConstants.defaultLongString,
        seoMetadata: AppConstants.defaultLongString,
        image: null,
        categoryType: CategoryTypesItem.defaultObj(),
        parent: null,
        children: 0,
        isFavorite: false,
      );

  Category copyWith({
    String? id,
    String? uniqueName,
    int? level,
    String? name,
    String? description,
    String? seoMetadata,
    Media? image,
    CategoryTypesItem? categoryType,
    CategoriesItem? parent,
    int? children,
    bool? isFavorite,
  }) {
    return Category(
      id: id ?? this.id,
      uniqueName: uniqueName ?? this.uniqueName,
      level: level ?? this.level,
      name: name ?? this.name,
      description: description ?? this.description,
      seoMetadata: seoMetadata ?? this.seoMetadata,
      image: image ?? this.image,
      categoryType: categoryType ?? this.categoryType,
      parent: parent ?? this.parent,
      children: children ?? this.children,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
