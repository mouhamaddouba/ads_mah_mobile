import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:flutter/widgets.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/favorite_ads/favorite_ads_tab_view_tab_bar_item_enum.dart';
import '../../providers/favorite_ads_controller_provider.dart';
import '../../providers/favorite_ads_tab_view_selected_view_provider.dart';

/// The selected favorites page. Switching slides the new page in from the side of the
/// segment that was tapped while the old one drifts out the other way.
class FavoriteAdsTabView extends ConsumerWidget {
  const FavoriteAdsTabView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedTab = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.tabViewSelectedTab,
      ),
    );

    final favoriteAdsTabViewSelectedView = ref.watch(
      favoriteAdsTabViewSelectedViewProvider,
    );

    final rtl = Directionality.of(context) == TextDirection.rtl;
    final index = FavoriteAdsTabViewTabBarItemEnum.values.indexOf(selectedTab);

    return AnimatedSwitcher(
      duration: AppMotion.page,
      reverseDuration: AppMotion.medium,
      switchInCurve: AppMotion.emphasizedDecelerate,
      switchOutCurve: AppMotion.emphasizedAccelerate,
      layoutBuilder: (current, previous) => Stack(
        alignment: AlignmentDirectional.topStart,
        children: [...previous, if (current != null) current],
      ),
      transitionBuilder: (child, animation) {
        final isIncoming = child.key == ValueKey(index);
        final sign = (isIncoming ? 1.0 : -1.0) * (index == 0 ? -1 : 1) * (rtl ? -1 : 1);
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween(begin: Offset(0.12 * sign, 0), end: Offset.zero).animate(animation),
            child: child,
          ),
        );
      },
      child: KeyedSubtree(
        key: ValueKey(index),
        child: favoriteAdsTabViewSelectedView,
      ),
    );
  }
}
