import 'dart:ui';

import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/global_widgets/riverpod/app_async_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/dashboard_controller_provider.dart';
import '../../providers/dashboard_pages_provider.dart';

class DashboardPagesView extends ConsumerWidget {
  const DashboardPagesView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final itemsAsyncValue = ref.watch(
      dashboardPagesProvider(
        context,
      ),
    );

    return AppAsyncValueWidget<Map<String, Widget>>(
      value: itemsAsyncValue,
      data: (
        Map<String, Widget> items,
      ) {
        return Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? child,
          ) {
            final selectedPageKey = ref
                .watch(
                  dashboardControllerProvider,
                )
                .selectedPageKey;

            // Tabs cross-fade through a soft blur instead of cutting
            return AnimatedSwitcher(
              duration: AppMotion.medium,
              reverseDuration: AppMotion.quick,
              switchInCurve: AppMotion.emphasizedDecelerate,
              switchOutCurve: AppMotion.emphasizedAccelerate,
              layoutBuilder: (currentChild, previousChildren) => Stack(
                fit: StackFit.expand,
                children: [
                  ...previousChildren,
                  if (currentChild != null) currentChild,
                ],
              ),
              transitionBuilder: (child, animation) => AnimatedBuilder(
                animation: animation,
                child: child,
                builder: (context, child) {
                  final t = animation.value;
                  final sigma = (1 - t) * 8;
                  return Opacity(
                    opacity: t.clamp(0.0, 1.0),
                    child: Transform.scale(
                      scale: 0.97 + 0.03 * t,
                      child: ImageFiltered(
                        enabled: sigma >= 0.3,
                        imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
                        child: child,
                      ),
                    ),
                  );
                },
              ),
              child: KeyedSubtree(
                key: ValueKey(selectedPageKey),
                child: items[selectedPageKey]!,
              ),
            );
          },
        );
      },
    );
  }
}
