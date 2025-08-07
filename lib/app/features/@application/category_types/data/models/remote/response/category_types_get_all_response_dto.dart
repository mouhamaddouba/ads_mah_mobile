import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';

class CategoryTypesGetAllResponseDto {
  final String id;
  final String? uniqueName;
  final String? name;
  final String? description;
  final String? seoMetadata;
  final bool isPrimary;
  final MediaDto? image;

  CategoryTypesGetAllResponseDto({
    required this.id,
    required this.uniqueName,
    required this.name,
    required this.description,
    required this.seoMetadata,
    required this.isPrimary,
    required this.image,
  });

  factory CategoryTypesGetAllResponseDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return CategoryTypesGetAllResponseDto(
      id: json['id'],
      uniqueName: json['uniqueName'],
      name: json['name'],
      description: json['description'],
      seoMetadata: json['seoMetadata'],
      isPrimary: json['isPrimary'] ?? false,
      image: json['image'] == null
          ? null
          : MediaDto.fromJson(
              json['image'],
            ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uniqueName': uniqueName,
      'name': name,
      'description': description,
      'seoMetadata': seoMetadata,
      'isPrimary': isPrimary,
      'image': image?.toJson(),
    };
  }
}
