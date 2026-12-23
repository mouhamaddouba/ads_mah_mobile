import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_controller_provider.dart';

class AdsHeaderView extends ConsumerWidget {
  const AdsHeaderView({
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

    final viewModels = ref.watch(
      adsControllerProvider.select(
        (value) => value.filteredViewModels,
      ),
    );

    final isWithGoToSearch = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithGoToSearch,
      ),
    );

    final title = ref.watch(
      adsControllerProvider.select(
        (value) => value.title,
      ),
    );

    final scheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        // Title
        if (title.isNotNullOrEmpty)
          Expanded(
            child: AnimatedSwitcher(
              duration: AppMotion.medium,
              switchInCurve: AppMotion.emphasizedDecelerate,
              transitionBuilder: (child, animation) => FadeTransition(opacity: animation, child: child),
              child: Text(
                title,
                key: ValueKey('$title-$isLoadingAdViewModels'),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 19,
                  height: 1.35,
                  fontWeight: FontWeight.w800,
                  color: scheme.onSurface.withValues(alpha: isLoadingAdViewModels ? 0.35 : 1),
                ),
              ),
            ),
          ),

        // Spacer
        if (!title.isNotNullOrEmpty && isWithGoToSearch) const Spacer(),

        // Go to search button
        if (isWithGoToSearch) ...[
          const SizedBox(width: 16),
          AppPressable(
            pressedScale: 0.9,
            onTap: () {
              if (isLoadingAdViewModels) {
                return;
              }

              final controller = ref.read(
                adsControllerProvider.notifier,
              );
              controller.toAdsSearch(
                categoryId: viewModels.firstOrNull?.data.category?.id ?? -1,
              );
            },
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: scheme.primary.withValues(alpha: 0.08),
              ),
              child: Icon(Icons.arrow_forward_rounded, size: 19, color: scheme.primary),
            ),
          ),
        ],
      ],
    );
  }
}
