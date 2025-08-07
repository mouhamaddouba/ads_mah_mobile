import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

class CategoryType {
  final String id;
  final String? uniqueName;
  final String? name;
  final String? description;
  final String? seoMetadata;
  final bool isPrimary;
  final Media? image;

  const CategoryType({
    required this.id,
    required this.uniqueName,
    required this.name,
    required this.description,
    required this.seoMetadata,
    required this.isPrimary,
    required this.image,
  });

  factory CategoryType.defaultObj() => CategoryType(
        id: '',
        uniqueName: null,
        name: AppConstants.defaultShortString,
        description: null,
        seoMetadata: null,
        isPrimary: false,
        image: null,
      );

  CategoryType copyWith({
    String? id,
    String? uniqueName,
    String? name,
    String? description,
    String? seoMetadata,
    bool? isPrimary,
    Media? image,
  }) {
    return CategoryType(
      id: id ?? this.id,
      uniqueName: uniqueName ?? this.uniqueName,
      name: name ?? this.name,
      description: description ?? this.description,
      seoMetadata: seoMetadata ?? this.seoMetadata,
      isPrimary: isPrimary ?? this.isPrimary,
      image: image ?? this.image,
    );
  }
}
