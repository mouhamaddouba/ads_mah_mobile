import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_widget_view_model_provider.dart';
import 'ad_address_widget.dart';
import 'ad_image_widget.dart';
import 'ad_price_widget.dart';
import 'ad_timestamp_widget.dart';
import 'ad_title_widget.dart';

/// List card (search, favorites, profiles): a paper card with the cover inset on the start side.
class VerticalAdWidget extends ConsumerWidget {
  const VerticalAdWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final viewModel = ref.watch(
      adWidgetViewModelProvider,
    );

    final title = viewModel.data.title;
    final price = viewModel.data.price;
    final address = viewModel.data.address;

    return Container(
      height: 148,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AdImageWidget(),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsetsDirectional.only(top: 6, bottom: 4, end: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AdTitleWidget(
                    title: title,
                  ),
                  const SizedBox(height: 4),
                  AdPriceWidget(
                    price: price,
                  ),
                  const Spacer(),
                  if (address != null)
                    AdAddressWidget(
                      address: address,
                    ),
                  const SizedBox(height: 3),
                  const AdTimestampWidget(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
