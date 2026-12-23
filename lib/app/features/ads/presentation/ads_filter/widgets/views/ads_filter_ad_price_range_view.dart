import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

import '../ads_filter_header_widget.dart';
import 'ads_filter_ad_max_price_input_view.dart';
import 'ads_filter_ad_min_price_input_view.dart';

/// Price range: two soft fields side by side, from and to.
class AdsFilterAdPriceRangeView extends StatelessWidget {
  const AdsFilterAdPriceRangeView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdsFilterHeaderWidget(
          title: context.localization.price,
          icon: Icons.payments_outlined,
          trailing: Text(
            context.localization.sp,
            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: scheme.onSurface.withValues(alpha: 0.45)),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(child: AdsFilterAdMinPriceInputView()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
              child: Container(width: 10, height: 2, color: scheme.onSurface.withValues(alpha: 0.25)),
            ),
            const Expanded(child: AdsFilterAdMaxPriceInputView()),
          ],
        ),
      ],
    );
  }
}
