import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../providers/ads_favorite_changes_tracking_provider.dart';
import '../../providers/ad_widget_view_model_provider.dart';
import '../../providers/ads_controller_provider.dart';

class AdFavoriteButtonWidget extends HookConsumerWidget {
  const AdFavoriteButtonWidget({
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

    final viewModel = ref.watch(
      adWidgetViewModelProvider,
    );

    final isFavoritedByCurrentUser = viewModel.data.isFavorited!;
    final ad = viewModel.data;

    // TODO: Fix later, should only watch value[ad.id!] but I needed to go with this solution to fix favorite ads page
    // Another way to solve: in ads view we could pass another parameter to make ad widgets not const but use ValueKey
    final adsFavoriteChangesTracking = ref.watch(
      adsFavoriteChangesTrackingProvider.select(
        (value) => value,
      ),
    );

    final isFavorited = adsFavoriteChangesTracking[ad.id!] ?? isFavoritedByCurrentUser;

    final isTogglingState = useState<bool>(
      false,
    );

    // AppPrintUtils.appPrint(
    //   '${viewModel.data.id!} favorite button ${isFavoritedState.value} - $adsFavoriteChangesTracking',
    // );

    return AppSkeletonizerWidget(
      isLoading: isLoadingAdViewModels,
      isIgnore: true,
      child: Stack(
        alignment: AlignmentDirectional.center,
        children: [
          // Background circle
          AppContainerWidget(
            width: AppDimensions.width30,
            height: AppDimensions.height30,
            borderRadius: AppDimensions.radius30,
          ),

          // Toggling loading
          if (isTogglingState.value)
            const AppProgressWidget(
              size: AppDimensions.circleSize30,
              padding: EdgeInsetsDirectional.zero,
            ),

          // Heart
          GestureDetector(
            child: AppIconWidget(
              iconData: isFavorited ? Icons.favorite : Icons.favorite_outline,
              color: isFavorited ? AppColors.red01 : context.theme.colorScheme.onSurface,
              size: AppDimensions.iconSize20,
              onTap: () async {
                final controller = ref.read(
                  adsControllerProvider.notifier,
                );
                await controller.toggleFavorite(
                  ad: ad,
                  currentIsFavorited: isFavorited,
                  onStart: () async {
                    isTogglingState.value = true;
                  },
                  onSuccess: (
                    String message,
                  ) async {
                    isTogglingState.value = false;
                  },
                  onFailure: (
                    String message,
                    DialogTypeEnum dialogTypeEnum,
                  ) async {
                    isTogglingState.value = false;

                    await context.showAlertDialog(
                      message: message,
                      dialogTypeEnum: dialogTypeEnum,
                      onOk: () => context.pop(),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}