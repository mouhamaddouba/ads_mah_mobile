import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/user_info_details_controller_provider.dart';
import '../../providers/user_info_details_tab_view_selected_view_provider.dart';
import 'user_info_details_tab_view_tab_bar_view.dart';

class UserInfoDetailsTabView extends ConsumerWidget {
  const UserInfoDetailsTabView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedView = ref.watch(
      userInfoDetailsTabViewSelectedViewProvider,
    );
    final selectedKey = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.tabViewSelectedTabKey,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const UserInfoDetailsTabViewTabBarView(),
        const SizedBox(height: 18),
        // Views cross-fade with a small rise; the height follows smoothly
        AnimatedSize(
          duration: AppMotion.medium,
          curve: AppMotion.emphasized,
          alignment: Alignment.topCenter,
          child: AnimatedSwitcher(
            duration: AppMotion.medium,
            switchInCurve: AppMotion.emphasizedDecelerate,
            switchOutCurve: Curves.easeOut,
            layoutBuilder: (current, previous) => Stack(
              alignment: Alignment.topCenter,
              children: [
                ...previous,
                if (current != null) current,
              ],
            ),
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween(begin: const Offset(0, 0.03), end: Offset.zero).animate(animation),
                child: child,
              ),
            ),
            child: KeyedSubtree(
              key: ValueKey(selectedKey),
              child: selectedView,
            ),
          ),
        ),
      ],
    );
  }
}
