import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_count_up_text.dart';
import 'package:ads_mah_mobile/app/core/utils/app_format_utils.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_details_controller_provider.dart';

/// The price, counting up once when the page opens (fast at first, settling on the value).
class AdDetailsAdPriceView extends ConsumerWidget {
  const AdDetailsAdPriceView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final price = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.viewModel.data.price,
      ),
    );

    if (price == null) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: scheme.primary.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          context.localization.freeGiveAway,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: scheme.primary),
        ),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Flexible(
          child: AppCountUpText(
            value: price,
            startFraction: 0.35,
            format: (value) => AppFormatUtils.formatPrice(price: value),
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: scheme.primary,
              height: 1.2,
              letterSpacing: -0.3,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          context.localization.sp,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: scheme.primary.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}
