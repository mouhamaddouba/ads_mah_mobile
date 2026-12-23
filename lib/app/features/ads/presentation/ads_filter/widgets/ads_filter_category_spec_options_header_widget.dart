import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ads_filter_options_type_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads_filter/providers/ads_filter_controller_provider.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AdsFilterCategorySpecOptionsHeaderWidget extends ConsumerWidget {
  final String title;

  const AdsFilterCategorySpecOptionsHeaderWidget({
    super.key,
    required this.title,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        AppPressable(
          pressedScale: 0.9,
          onTap: () {
            final controller = ref.read(
              adsFilterControllerProvider.notifier,
            );
            controller.updateCurrentFilterOptions(
              currentFilterOptions: AdsFilterOptionsTypeEnum.root,
            );
          },
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: scheme.onSurface.withValues(alpha: 0.06),
            ),
            child: Icon(Icons.arrow_back_rounded, size: 20, color: scheme.onSurface),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 18, height: 1.3, fontWeight: FontWeight.w800, color: scheme.onSurface),
          ),
        ),
      ],
    );
  }
}
