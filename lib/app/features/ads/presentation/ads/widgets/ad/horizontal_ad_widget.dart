import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_widget_view_model_provider.dart';
import 'ad_address_widget.dart';
import 'ad_image_widget.dart';
import 'ad_price_widget.dart';
import 'ad_timestamp_widget.dart';
import 'ad_title_widget.dart';

/// Shelf card (home sections, relevant ads): a tall illustrated cover with the text set
/// directly under it, no box around, like a magazine thumbnail.
class HorizontalAdWidget extends ConsumerWidget {
  static const width = 196.0;

  const HorizontalAdWidget({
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

    final title = viewModel.data.title;
    final price = viewModel.data.price;
    final address = viewModel.data.address;

    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AdImageWidget(),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AdPriceWidget(
                  price: price,
                ),
                const SizedBox(height: 2),
                SizedBox(
                  height: 40,
                  child: AdTitleWidget(
                    title: title,
                  ),
                ),
                const SizedBox(height: 6),
                if (address != null)
                  AdAddressWidget(
                    address: address,
                  ),
                const SizedBox(height: 2),
                const AdTimestampWidget(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
