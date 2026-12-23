import 'dart:math' as math;
import 'dart:ui';

import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_orbit_loader.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_details_controller_provider.dart';
import '../../values/ad_details_texts.dart';
import 'ad_details_bottom_bar_favorite_view.dart';

/// Floating frosted action bar.
///
/// Once the price block has scrolled out of sight, the bar quietly grows a compact price on its
/// leading side, so the answer to "how much?" is always one glance away.
class AdDetailsBottomBarView extends HookConsumerWidget {
  final ScrollController scrollController;

  /// Scroll offset after which the compact price shows in the bar.
  final double priceRevealOffset;

  const AdDetailsBottomBarView({
    super.key,
    required this.scrollController,
    required this.priceRevealOffset,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = context.theme.colorScheme;
    final isDark = context.theme.brightness == Brightness.dark;
    final texts = AdDetailsTexts.of(context);
    final bottom = MediaQuery.paddingOf(context).bottom;

    final isFetchingChat = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isFetchingChat,
      ),
    );

    final viewModel = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.viewModel,
      ),
    );

    final currentUser = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.currentUser,
      ),
    );

    final ad = viewModel.data;
    final isCurrentUserAd = ad.user?.id != null && ad.user?.id == currentUser?.id;
    final price = ad.price;

    final showPrice = useListenableSelector(
      scrollController,
      () => scrollController.hasClients && scrollController.offset > priceRevealOffset,
    );

    final Widget content;
    if (isCurrentUserAd) {
      content = _PrimaryPill(
        icon: Icons.tune_rounded,
        label: context.localization.manage,
        onTap: () => ref.read(adDetailsControllerProvider.notifier).toMyAds(),
      );
    } else {
      content = Row(
        children: [
          // Compact price, revealed after scrolling past the price block
          AnimatedSize(
            duration: AppMotion.medium,
            curve: AppMotion.emphasized,
            alignment: AlignmentDirectional.centerStart,
            child: AnimatedSwitcher(
              duration: AppMotion.medium,
              switchInCurve: AppMotion.emphasizedDecelerate,
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween(begin: const Offset(0, 0.4), end: Offset.zero).animate(animation),
                  child: child,
                ),
              ),
              child: showPrice
                  ? Padding(
                      key: const ValueKey('price'),
                      padding: const EdgeInsetsDirectional.only(start: 10, end: 12),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            price == null ? context.localization.freeGiveAway : texts.compactPrice(price),
                            maxLines: 1,
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: scheme.onSurface, height: 1.2),
                          ),
                          if (price != null)
                            Text(
                              context.localization.sp,
                              style: TextStyle(fontSize: 11, color: scheme.onSurface.withValues(alpha: 0.5), height: 1.2),
                            ),
                        ],
                      ),
                    )
                  : const SizedBox(key: ValueKey('none'), height: 1),
            ),
          ),

          // Message
          Expanded(
            child: _PrimaryPill(
              icon: Icons.chat_bubble_rounded,
              label: context.localization.message,
              isLoading: isFetchingChat,
              onTap: () => ref.read(adDetailsControllerProvider.notifier).onMessagePressed(),
            ),
          ),

          const SizedBox(width: 8),

          // Favorite
          const AdDetailsBottomBarFavoriteView(),
        ],
      );
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, math.max(bottom, 12) + 4),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(34),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.12),
              blurRadius: 30,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(34),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              height: 68,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: scheme.surface.withValues(alpha: isDark ? 0.74 : 0.82),
                borderRadius: BorderRadius.circular(34),
                border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
              ),
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}

class _PrimaryPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isLoading;
  final VoidCallback onTap;

  const _PrimaryPill({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppPressable(
      onTap: isLoading ? null : onTap,
      pressedScale: 0.97,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          gradient: LinearGradient(
            begin: AlignmentDirectional.centerStart,
            end: AlignmentDirectional.centerEnd,
            colors: [
              scheme.primary,
              Color.lerp(scheme.primary, scheme.tertiary, 0.28)!,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: scheme.primary.withValues(alpha: 0.32),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: AnimatedSwitcher(
          duration: AppMotion.quick,
          child: isLoading
              ? AppOrbitLoader(
                  key: const ValueKey('loading'),
                  size: 28,
                  color: scheme.onPrimary,
                )
              : Row(
                  key: const ValueKey('label'),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 18, color: scheme.onPrimary),
                    const SizedBox(width: 8),
                    Text(
                      label,
                      style: TextStyle(color: scheme.onPrimary, fontWeight: FontWeight.w800, fontSize: 16, height: 1.2),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
