import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ad_widget_view_model_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/ad_widget_variation_enum.dart';
import '../../providers/ad_widget_variation_provider.dart';

class AdTimestampWidget extends ConsumerWidget {
  const AdTimestampWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModel = ref.watch(
      adWidgetViewModelProvider,
    );

    final ad = viewModel.data;
    final formattedCreatedAt = ad.formattedCreatedAt;
    final formattedPublishedAt = ad.formattedPublishedAt;

    final widgetVariation = ref.watch(
      adWidgetVariationProvider,
    );

    final muted = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5);
    final text = widgetVariation == AdWidgetVariationEnum.manage
        ? formattedCreatedAt == null
            ? ''
            : '${context.localization.wasCreatedAt} ${formattedCreatedAt}'
        : formattedPublishedAt == null
            ? ''
            : formattedPublishedAt;
    if (text.isEmpty) {
      return const SizedBox.shrink();
    }
    return Row(
      children: [
        Icon(Icons.schedule_rounded, size: 13, color: muted),
        const SizedBox(width: 3),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11.5, color: muted, height: 1.3),
          ),
        ),
      ],
    );
  }
}