import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';

import '../../../data/models/remote/response/category_types_get_all_response_dto.dart';
import '../category_type.dart';

extension CategoryTypesGetAllResponseDtoExtensions on CategoryTypesGetAllResponseDto {
  CategoryType get toDomain => CategoryType(
        id: id,
        uniqueName: uniqueName,
        name: name,
        description: description,
        seoMetadata: seoMetadata,
        isPrimary: isPrimary,
        image: image?.toDomain,
      );
}

extension CategoryTypesGetAllResponseDtoListExtensions on List<CategoryTypesGetAllResponseDto> {
  List<CategoryType> get toDomainList => map(
        (item) => item.toDomain,
      ).toList();
}
