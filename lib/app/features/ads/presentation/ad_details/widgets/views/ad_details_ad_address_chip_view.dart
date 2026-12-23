import 'package:ads_mah_mobile/app/core/motion/app_count_up_text.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_details_controller_provider.dart';
import '../../values/ad_details_texts.dart';

/// Location chip followed by quiet facts: when it was published and how many saw it.
class AdDetailsAdAddressChipView extends ConsumerWidget {
  const AdDetailsAdAddressChipView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final texts = AdDetailsTexts.of(context);
    final ad = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.viewModel.data,
      ),
    );

    final address = ad.address ?? '';
    final publishedAt = ad.formattedPublishedAt ?? ad.formattedCreatedAt ?? '';
    final views = ad.views ?? 0;
    final muted = scheme.onSurface.withValues(alpha: 0.55);

    Widget fact(IconData icon, Widget text) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: muted),
            const SizedBox(width: 5),
            text,
          ],
        );

    final factStyle = TextStyle(fontSize: 13, color: muted, fontWeight: FontWeight.w600, height: 1.2);

    return Wrap(
      spacing: 14,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (address.isNotEmpty)
          Container(
            padding: const EdgeInsetsDirectional.fromSTEB(8, 6, 12, 6),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.place_rounded, size: 17, color: scheme.primary),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    address,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: scheme.onSurface, height: 1.2),
                  ),
                ),
              ],
            ),
          ),
        if (publishedAt.isNotEmpty) fact(Icons.schedule_rounded, Text(publishedAt, style: factStyle)),
        if (views > 0)
          fact(
            Icons.visibility_outlined,
            AppCountUpText(
              value: views,
              delay: const Duration(milliseconds: 400),
              format: (value) => texts.views(value.toInt()),
              style: factStyle,
            ),
          ),
      ],
    );
  }
}
