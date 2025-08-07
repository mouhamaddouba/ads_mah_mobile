import 'package:ads_mah_mobile/app/features/@application/category_types/domain/entities/mappers/category_types_item_mappers.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';

import '../../../data/models/remote/response/categories_get_all_response_dto.dart';
import '../category.dart';
import 'categories_item_mappers.dart';

extension CategoriesGetAllResponseDtoExtensions on CategoriesGetAllResponseDto {
  Category get toDomain => Category(
        id: id,
        uniqueName: uniqueName,
        level: level,
        name: name,
        description: description,
        seoMetadata: seoMetadata,
        image: image?.toDomain,
        categoryType: categoryType.toDomain,
        parent: parent?.toDomain,
        children: children,
        isFavorite: isFavorite,
      );
}

extension CategoriesGetAllResponseDtoListExtensions on List<CategoriesGetAllResponseDto> {
  List<Category> get toDomainList => map(
        (item) => item.toDomain,
      ).toList();
}
