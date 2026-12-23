import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/user_info_details/providers/user_info_details_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/user_info_details_tab_view_tab_bar_items_provider.dart';

/// Segmented control with a pill that glides (softly overshooting) to the selected segment.
class UserInfoDetailsTabViewTabBarView extends ConsumerWidget {
  const UserInfoDetailsTabViewTabBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final items = ref.watch(
      userInfoDetailsTabViewTabBarItemsProvider(
        context,
      ),
    );

    final selectedKey = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.tabViewSelectedTabKey,
      ),
    );

    final keys = items.keys.toList();
    final selectedIndex = keys.indexOf(selectedKey).clamp(0, keys.length - 1);
    final rtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: scheme.onSurface.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(24),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final segment = constraints.maxWidth / keys.length;
          final x = (rtl ? keys.length - 1 - selectedIndex : selectedIndex) * segment;
          return Stack(
            children: [
              AnimatedPositioned(
                duration: AppMotion.medium,
                curve: AppMotion.softBack,
                left: x,
                top: 0,
                bottom: 0,
                width: segment,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: scheme.surface,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10, offset: const Offset(0, 3)),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  for (final key in keys)
                    Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          if (key == selectedKey) return;
                          HapticFeedback.selectionClick();
                          ref.read(userInfoDetailsControllerProvider.notifier).updateTabViewSelectedTab(key: key);
                        },
                        child: Center(
                          child: AnimatedDefaultTextStyle(
                            duration: AppMotion.quick,
                            style: TextStyle(
                              fontFamily: DefaultTextStyle.of(context).style.fontFamily,
                              fontSize: 14,
                              height: 1.2,
                              fontWeight: key == selectedKey ? FontWeight.w800 : FontWeight.w600,
                              color: key == selectedKey ? scheme.onSurface : scheme.onSurface.withValues(alpha: 0.5),
                            ),
                            child: Text(items[key]?.text ?? '', maxLines: 1),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
