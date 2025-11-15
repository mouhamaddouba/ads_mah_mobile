import '../../../data/models/remote/response/categories_get_all_response_dto.dart';
import '../../../../../categories/domain/entities/category.dart';

extension CategoriesGetAllResponseDtoExtensions on CategoriesGetAllResponseDto {
  Category get toDomain => Category(
        id: 0, title: '',
        hierarchyRank: 0,
        // uniqueName: uniqueName,
        // level: level,
        // name: name,
        // description: description,
        // seoMetadata: seoMetadata,
        // image: image?.toDomain,
        // categoryType: categoryType.toDomain,
        // parent: parent?.toDomain,
        // children: children,
        // isFavorite: isFavorite,
      );
}

extension CategoriesGetAllResponseDtoListExtensions on List<CategoriesGetAllResponseDto> {
  List<Category> get toDomainList => map(
        (item) => item.toDomain,
      ).toList();
}