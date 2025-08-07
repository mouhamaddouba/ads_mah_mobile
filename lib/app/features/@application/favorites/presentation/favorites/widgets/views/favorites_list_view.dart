import 'package:ads_mah_mobile/app/features/@application/favorites/core/constants/enums/favorite_types_enum.dart';
import 'package:ads_mah_mobile/app/features/@application/products/presentation/products/products_page.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../providers/favorites_controller_provider.dart';

class FavoritesListView extends HookConsumerWidget {
  const FavoritesListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final favoriteType = ref.watch(
      favoritesControllerProvider.select(
        (value) => value.favoriteType,
      ),
    );

    return _getPage(
      favoriteType: favoriteType,
      ref: ref,
    );
  }

  Widget _getPage({
    required String? favoriteType,
    required WidgetRef ref,
  }) {
    if (favoriteType == FavoriteTypesEnum.product.key) {
      return ProductsPage(
        withAppBar: false,
        isFavorite: true,
      );
    }

    // if (favoriteType == FavoriteTypesEnum.category.key) {
    //   return const SizedBox.shrink();
    // }

    // if (favoriteType == FavoriteTypesEnum.productVariation.key) {
    //   return const SizedBox.shrink();
    // }

    return const SizedBox.shrink();
  }
}
