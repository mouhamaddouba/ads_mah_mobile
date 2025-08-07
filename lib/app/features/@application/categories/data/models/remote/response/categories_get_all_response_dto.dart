import 'package:ads_mah_mobile/app/features/@application/category_types/data/models/remote/category_types_item_dto.dart';
import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';

import '../categories_item_dto.dart';

class CategoriesGetAllResponseDto {
  final String id;
  final String? uniqueName;
  final int level;
  final String? name;
  final String? description;
  final String? seoMetadata;
  final MediaDto? image;
  final CategoryTypesItemDto categoryType;
  final CategoriesItemDto? parent;
  final int children;
  final bool isFavorite;

  CategoriesGetAllResponseDto({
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

  factory CategoriesGetAllResponseDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return CategoriesGetAllResponseDto(
      id: json['id'],
      uniqueName: json['uniqueName'],
      level: json['level'],
      name: json['name'],
      description: json['description'],
      seoMetadata: json['seoMetadata'],
      image: json['image'] == null
          ? null
          : MediaDto.fromJson(
              json['image'],
            ),
      categoryType: CategoryTypesItemDto.fromJson(
        json['categoryType'],
      ),
      parent: json['parent'] == null
          ? null
          : CategoriesItemDto.fromJson(
              json['parent'],
            ),
      children: json['children'],
      isFavorite: json['isFavorite'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uniqueName': uniqueName,
      'level': level,
      'name': name,
      'description': description,
      'seoMetadata': seoMetadata,
      'image': image?.toJson(),
      'categoryType': categoryType.toJson(),
      'parent': parent?.toJson(),
      'children': children,
      'isFavorite': isFavorite,
    };
  }
}
