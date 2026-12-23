import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pop_burst.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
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
      child: AppPopBurst(
        active: isFavorited,
        size: 56,
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.85),
            shape: BoxShape.circle,
          ),
          child: Opacity(
            opacity: isTogglingState.value ? 0.6 : 1,
            child: AppIconWidget(
                iconData: isFavorited ? Icons.favorite_rounded : Icons.favorite_outline_rounded,
                color: isFavorited ? const Color(0xFFE2553F) : const Color(0xFF1E1B16),
                size: 18,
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
                        onOk: () {
                          ref.router.pop();
                        },
                      );
                    },
                  );
                },
              ),
          ),
        ),
      ),
    );
  }
}