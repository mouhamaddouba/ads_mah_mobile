import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/providers/ad_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../providers/ads_favorite_changes_tracking_provider.dart';

class AdDetailsBottomBarFavoriteView extends HookConsumerWidget {
  const AdDetailsBottomBarFavoriteView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingAdDetailsViewModel = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isLoadingAdDetailsViewModel,
      ),
    );

    final viewModel = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.viewModel,
      ),
    );

    final adId = viewModel.data.id!;

    final adFavoriteChangeValueFromAnotherUi = ref.watch(
      adsFavoriteChangesTrackingProvider.select(
        (value) => value[adId],
      ),
    );

    final isAdFavorited = ref.watch(
      adDetailsControllerProvider.select(
        (value) => adFavoriteChangeValueFromAnotherUi ?? value.isAdFavorited,
      ),
    );

    final isAdBeingFavoriteToggled = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isAdBeingFavoriteToggled,
      ),
    );

    print(
      'built ad details bottom favorite button of id $adId and value ($adFavoriteChangeValueFromAnotherUi)',
    );

    return AppSkeletonizerWidget(
      isLoading: isLoadingAdDetailsViewModel,
      isIgnoreWidget: true,
      child: Stack(
        alignment: AlignmentDirectional.center,
        children: [
          // Background circle
          AppContainerWidget(
            color: AppColors.fillingSecondary,
            width: AppDimensions.width50,
            height: AppDimensions.height50,
            borderRadius: AppDimensions.radius50,
          ),

          // Toggling loading
          if (isAdBeingFavoriteToggled)
            const AppProgressWidget(
              size: AppDimensions.circleSize50,
              padding: EdgeInsetsDirectional.zero,
            ),

          // Heart
          AppIconWidget(
            iconData: isAdFavorited ? Icons.favorite : Icons.favorite_outline,
            color: isAdFavorited ? AppColors.red01 : context.theme.colorScheme.onSurface,
            size: AppDimensions.iconSize24,
            onTap: () async {
              final controller = ref.read(
                adDetailsControllerProvider.notifier,
              );
              await controller.toggleFavorite(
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
          ),
        ],
      ),
    );
  }
}