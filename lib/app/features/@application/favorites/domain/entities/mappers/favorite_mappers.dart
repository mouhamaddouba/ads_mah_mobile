import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/mappers/categories_item_mappers.dart';
import 'package:ads_mah_mobile/app/features/@application/products/domain/entities/mappers/product_variations_item_mappers.dart';
import 'package:ads_mah_mobile/app/features/@application/products/domain/entities/mappers/products_item_mappers.dart';
import '../../../data/models/remote/response/favorites_get_all_response_dto.dart';
import '../favorite.dart';

extension FavoritesGetAllResponseDtoExtensions on FavoritesGetAllResponseDto {
  Favorite get toDomain =>
      Favorite(
        type: type,
        notes: notes,
        category: category?.toDomain,
        product: product?.toDomain,
        productVariation: productVariation?.toDomain,
      );
}

extension ListFavoritesGetAllResponseDtoExtensions on List<
    FavoritesGetAllResponseDto> {
  List<Favorite> get toDomainList =>
      map(
            (element) => element.toDomain,
      ).toList();
}
