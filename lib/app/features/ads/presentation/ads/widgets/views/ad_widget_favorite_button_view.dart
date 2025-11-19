import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_widget_index_provider.dart';
import '../../providers/ads_controller_provider.dart';

class AdWidgetFavoriteButtonView extends ConsumerWidget {
  const AdWidgetFavoriteButtonView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingAdViewModels = ref.watch(
      adsControllerProvider.select(
        (value) => value.isLoadingAdViewModels,
      ),
    );

    final index = ref.watch(
      adWidgetIndexProvider,
    );

    final isFavoriteBeingToggled = ref.watch(
      adsControllerProvider.select(
        (value) => value.isTogglingFavorite && value.viewModelIndexBeingFavoriteToggled == index,
      ),
    );

    final viewModels = ref.watch(
      adsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final viewModel = viewModels[index];

    final isFavoritedByCurrentUser = viewModel.data.isFavorited!;
    final adId = viewModel.data.id!;

    return AppSkeletonizerWidget(
        isLoading: isLoadingAdViewModels,
        isIgnoreWidget: true,
        child: () {
          if (isFavoriteBeingToggled) {
            const AppProgressWidget(
              size: AppDimensions.circleSize20,
            );
          }

          return AppIconWidget(
            // Maybe change to app icon button widget or button widget with icon
            iconData: isFavoritedByCurrentUser ? Icons.favorite : Icons.favorite_outline,
            withBackground: true,
            backgroundColor: context.theme.colorScheme.surface,
            color: isFavoritedByCurrentUser ? AppColors.red01 : context.theme.colorScheme.onSurface,
            enableBackgroundColor: true,
            size: AppDimensions.iconSize20,
            backgroundSize: AppDimensions.iconSize30,
            onTap: () async {
              final controller = ref.read(
                adsControllerProvider.notifier,
              );
              await controller.toggleAdFavorite(
                viewModelIndex: index,
                userId: 71,
                adId: adId,
                onSuccess: (
                  String message,
                ) async {},
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                    onOk: () => context.pop(),
                  );
                },
              );
            },
          );
        }());
  }
}