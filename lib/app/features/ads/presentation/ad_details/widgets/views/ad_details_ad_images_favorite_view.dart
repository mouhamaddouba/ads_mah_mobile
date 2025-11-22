import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../providers/ads_favorite_changes_tracking_provider.dart';
import '../../providers/ad_details_controller_provider.dart';

class AdDetailsAdImagesFavoriteView extends HookConsumerWidget {
  const AdDetailsAdImagesFavoriteView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final adsFavoriteChangesTracking = ref.watch(
    //   adsFavoriteChangesTrackingProvider,
    // );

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

    // final isFavoritedByCurrentUser = viewModel.data.isFavorited!;
    final isAdFavoritedByUserFromApi = viewModel.data.isFavorited!;
    final favoritesCount =
        viewModel.data.favoritesCount! + (isAdFavorited ? 1 : 0) - (isAdFavoritedByUserFromApi ? 1 : 0);

    // final isTogglingState = useState<bool>(
    //   false,
    // );

    // final isFavoritedState = useState<bool>(
    //   isFavoritedByCurrentUser,
    // );

    print(
      'built ad details images favorite button of id $adId and value ($adFavoriteChangeValueFromAnotherUi)',
    );

    return AppSkeletonizerWidget(
      isLoading: isLoadingAdDetailsViewModel,
      isIgnoreWidget: true,
      child: AppContainerWidget(
        height: AppDimensions.height50,
        width: AppDimensions.height70,
        child:
            // Toggling loading
            isAdBeingFavoriteToggled
                ? const AppProgressWidget(
                    size: AppDimensions.circleSize30,
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Favorites count
                      if (favoritesCount > 0)
                        AppTextWidget(
                          '$favoritesCount',
                        ),

                      // Space
                      if (favoritesCount > 0)
                        const Gap(
                          AppDimensions.marginOrPadding10,
                        ),

                      // Heart
                      AppIconWidget(
                        iconData: isAdFavorited ? Icons.favorite : Icons.favorite_outline,
                        color: isAdFavorited ? AppColors.red01 : context.theme.colorScheme.onSurface,
                      ),
                    ],
                  ),
        onTap: () async {
          // isTogglingState.value = true;

          final controller = ref.read(
            adDetailsControllerProvider.notifier,
          );
          await controller.toggleFavorite(
            adId: adId,
            onSuccess: (
              String message,
            ) async {
              // isTogglingState.value = false;
              // isFavoritedState.value = !isFavoritedState.value;
            },
            onFailure: (
              String message,
              DialogTypeEnum dialogTypeEnum,
            ) async {
              // isTogglingState.value = false;

              await context.showAlertDialog(
                message: message,
                dialogTypeEnum: dialogTypeEnum,
                onOk: () => context.pop(),
              );
            },
          );
        },
      ),
    );
  }
}