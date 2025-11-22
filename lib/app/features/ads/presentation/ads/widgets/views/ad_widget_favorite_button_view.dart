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
import '../../providers/ad_widget_index_provider.dart';
import '../../providers/ads_controller_provider.dart';
import '../../view_models/ad_view_model.dart';

class AdWidgetFavoriteButtonView extends HookConsumerWidget {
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

    final viewModel = ref.watch(
      adsControllerProvider.select(
        (value) => index < value.viewModels.length ? value.viewModels[index] : AdViewModel.defaultObj(),
      ),
    );

    final isFavoritedByCurrentUser = viewModel.data.isFavorited!;
    final adId = viewModel.data.id!;

    final adFavoriteChangeValueFromAnotherUi = ref.watch(
      adsFavoriteChangesTrackingProvider.select(
        (value) => value[adId],
      ),
    );

    print(
      'built ad favorite button of id $adId and value ($adFavoriteChangeValueFromAnotherUi)',
    );

    final isTogglingState = useState<bool>(
      false,
    );

    final isFavoritedState = useState<bool>(
      adFavoriteChangeValueFromAnotherUi ?? isFavoritedByCurrentUser,
    );

    useEffect(
      () {
        isFavoritedState.value = adFavoriteChangeValueFromAnotherUi ?? isFavoritedState.value;
        return;
      },
      [
        adFavoriteChangeValueFromAnotherUi,
      ],
    );

    return AppSkeletonizerWidget(
      isLoading: isLoadingAdViewModels,
      isIgnoreWidget: true,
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
          AppIconWidget(
            iconData: isFavoritedState.value ? Icons.favorite : Icons.favorite_outline,
            color: isFavoritedState.value ? AppColors.red01 : context.theme.colorScheme.onSurface,
            size: AppDimensions.iconSize20,
            onTap: () async {
              isTogglingState.value = true;

              final controller = ref.read(
                adsControllerProvider.notifier,
              );
              await controller.toggleFavorite(
                adId: adId,
                currentIsFavorited: isFavoritedState.value,
                onSuccess: (
                  String message,
                ) async {
                  isTogglingState.value = false;
                  isFavoritedState.value = !isFavoritedState.value;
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
        ],
      ),
    );
  }
}