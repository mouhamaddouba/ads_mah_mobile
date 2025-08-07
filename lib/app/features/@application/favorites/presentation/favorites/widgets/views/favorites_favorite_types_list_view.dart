import 'package:collection/collection.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/favorites_controller_provider.dart';
import '../../providers/favorites_favorite_types_index_provider.dart';
import '../../view_models/favorite_types_view_model.dart';
import '../favorite_type_widget.dart';

class FavoritesFavoriteTypesListView extends ConsumerWidget {
  const FavoritesFavoriteTypesListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final favoriteStatusViewModels = ref.watch(
      favoritesControllerProvider.select(
        (value) => value.favoriteTypesViewModels,
      ),
    );

    // List
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppDimensions.marginOrPadding16,
        ),
        child: Wrap(
          alignment: WrapAlignment.start,
          spacing: AppDimensions.marginOrPadding10,
          children: favoriteStatusViewModels.mapIndexed(
            (
              int index,
              FavoriteTypesViewModel contentType,
            ) {
              return ProviderScope(
                overrides: [
                  favoritesFavoriteTypesIndexProvider.overrideWithValue(
                    index,
                  ),
                ],
                child: const FavoriteTypeWidget(),
              );
            },
          ).toList(),
        ),
      ),
    );
  }
}
