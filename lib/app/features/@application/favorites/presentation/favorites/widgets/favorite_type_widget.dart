import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/favorites_types_translation_provider.dart';
import '../providers/favorites_controller_provider.dart';
import '../providers/favorites_favorite_types_index_provider.dart';

class FavoriteTypeWidget extends ConsumerWidget {
  const FavoriteTypeWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final favoriteTypesViewModels = ref.watch(
      favoritesControllerProvider.select(
        (value) => value.favoriteTypesViewModels,
      ),
    );

    final favoriteTypesIndex = ref.read(
      favoritesFavoriteTypesIndexProvider,
    );

    final favoriteStatusViewModel = favoriteTypesViewModels[favoriteTypesIndex];

    return AppTextWidget(
      ref.watch(
        favoritesTypesTranslationProvider(
          favoriteStatusViewModel.data.key,
        ),
      ),
      isChip: true,
      withBackground: true,
      withBorder: true,
      borderColor: favoriteStatusViewModel.isSelected ? context.theme.colorScheme.primary : context.theme.colorScheme.surface,
      onWidgetTap: () {
        final controller = ref.watch(
          favoritesControllerProvider.notifier,
        );
        controller.selectFavoriteTypes(
          favoriteTypesIndex: favoriteTypesIndex,
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
          },
        );
      },
    );
  }
}
