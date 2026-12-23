import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pop_burst.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/providers/ad_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../providers/ads_favorite_changes_tracking_provider.dart';

/// Shared favorite state and toggle of the ad details page (header chip and bottom bar heart).
abstract final class AdDetailsFavorite {
  /// Whether the ad is favorited, taking changes made on other screens into account.
  static bool watchIsFavorited(WidgetRef ref) {
    final adId = ref.watch(adDetailsControllerProvider.select((value) => value.viewModel.data.id)) ?? -1;
    final fromAnotherUi = ref.watch(adsFavoriteChangesTrackingProvider.select((value) => value[adId]));
    final fromApi = ref.watch(adDetailsControllerProvider.select((value) => value.viewModel.data.isFavorited)) ?? false;
    return fromAnotherUi ?? fromApi;
  }

  static Future<void> toggle(BuildContext context, WidgetRef ref) async {
    final adId = ref.read(adDetailsControllerProvider).viewModel.data.id;
    if (adId == null) return;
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
        if (!context.mounted) return;
        await context.showAlertDialog<void>(
          message: message,
          dialogTypeEnum: dialogTypeEnum,
          onOk: () {
            ref.router.pop();
          },
        );
      },
    );
  }
}

/// Heart of the floating action bar: pops with a burst of seeds when the ad is saved.
class AdDetailsBottomBarFavoriteView extends ConsumerWidget {
  const AdDetailsBottomBarFavoriteView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = context.theme.colorScheme;
    final isFavorited = AdDetailsFavorite.watchIsFavorited(ref);
    final isToggling = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isAdBeingFavoriteToggled,
      ),
    );
    const heart = Color(0xFFE0475B);

    return Semantics(
      button: true,
      toggled: isFavorited,
      child: AppPressable(
        onTap: () => AdDetailsFavorite.toggle(context, ref),
        pressedScale: 0.88,
        child: AnimatedContainer(
          duration: AppMotion.medium,
          curve: AppMotion.emphasized,
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isFavorited ? heart.withValues(alpha: 0.12) : scheme.onSurface.withValues(alpha: 0.05),
          ),
          child: AnimatedOpacity(
            duration: AppMotion.quick,
            opacity: isToggling ? 0.55 : 1,
            child: AppPopBurst(
              active: isFavorited,
              color: heart,
              size: 74,
              child: AnimatedSwitcher(
                duration: AppMotion.quick,
                transitionBuilder: (child, animation) => FadeTransition(opacity: animation, child: child),
                child: Icon(
                  isFavorited ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  key: ValueKey(isFavorited),
                  color: isFavorited ? heart : scheme.onSurface,
                  size: 25,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
