import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../providers/favorite_index_provider.dart';
import '../providers/favorites_controller_provider.dart';

class FavoriteWidget extends ConsumerWidget {
  const FavoriteWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      favoritesControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final viewModels = ref.watch(
      favoritesControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.watch(favoriteIndexProvider);

    final viewModel = viewModels[index];
    final favorite = viewModel.data;

    return AppTextWidget(
      favorite.type,
    );
  }
}
