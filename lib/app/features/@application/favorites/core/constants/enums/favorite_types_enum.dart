import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';

enum FavoriteTypesEnum {
  category(key: 'Category', route: AppRouterEnum.products // Add category  page
      ),
  store(
    key: 'Store',
    route: AppRouterEnum.stores,
  ),
  product(
    key: 'Product',
    route: AppRouterEnum.products,
  ),
  productVariation(
    key: 'ProductVariation',
    route: AppRouterEnum.products, // Add product variation  page
  ),
  ;

  final String key;
  final AppRouterEnum route;

  const FavoriteTypesEnum({
    required this.key,
    required this.route,
  });

  static List<FavoriteTypesEnum> get filter => [
        product,
      ];
}
