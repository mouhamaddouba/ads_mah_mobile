import 'dart:ui';

import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pop_burst.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_details_controller_provider.dart';
import 'ad_details_bottom_bar_favorite_view.dart';

/// Frosted favorites chip on the cover: heart + how many people saved the ad.
/// The number rolls when it changes.
class AdDetailsAdImagesFavoriteView extends ConsumerWidget {
  /// 0 on the photo (dark glass), 1 on the collapsed bar (plain).
  final double glassT;

  const AdDetailsAdImagesFavoriteView({
    super.key,
    this.glassT = 0,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final isFavorited = AdDetailsFavorite.watchIsFavorited(ref);
    final favoritesCount = ref.watch(
          adDetailsControllerProvider.select(
            (value) => value.viewModel.data.favoritesCount,
          ),
        ) ??
        0;
    final foreground = Color.lerp(Colors.white, scheme.onSurface, glassT)!;
    const heart = Color(0xFFFF5A6E);

    return AppPressable(
      onTap: () => AdDetailsFavorite.toggle(context, ref),
      pressedScale: 0.9,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Color.lerp(Colors.black.withValues(alpha: 0.22), scheme.onSurface.withValues(alpha: 0.06), glassT),
              border: Border.all(color: Color.lerp(Colors.white.withValues(alpha: 0.25), Colors.transparent, glassT)!),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppPopBurst(
                  active: isFavorited,
                  color: heart,
                  size: 54,
                  haptic: false,
                  child: Icon(
                    isFavorited ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                    size: 19,
                    color: isFavorited ? heart : foreground,
                  ),
                ),
                if (favoritesCount > 0) ...[
                  const SizedBox(width: 6),
                  AnimatedSwitcher(
                    duration: AppMotion.medium,
                    transitionBuilder: (child, animation) => SlideTransition(
                      position: Tween(begin: const Offset(0, 0.6), end: Offset.zero).animate(
                        CurvedAnimation(parent: animation, curve: AppMotion.emphasizedDecelerate),
                      ),
                      child: FadeTransition(opacity: animation, child: child),
                    ),
                    child: Text(
                      '$favoritesCount',
                      key: ValueKey(favoritesCount),
                      style: TextStyle(color: foreground, fontWeight: FontWeight.w800, fontSize: 14, height: 1.2),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
