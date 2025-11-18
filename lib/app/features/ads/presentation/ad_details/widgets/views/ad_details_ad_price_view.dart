import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_format_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_details_controller_provider.dart';

class AdDetailsAdPriceView extends ConsumerWidget {
  const AdDetailsAdPriceView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModel = ref.read(
      adDetailsControllerProvider.select(
        (value) => value.viewModel,
      ),
    );

    final price = viewModel.data.price;

    return AppTextWidget(
      price == null
          ? context.localization.freeGiveAway
          : '${AppFormatUtils.formatPrice(
              price: price,
            )} ${context.localization.sp}',
      fontSize: AppDimensions.fontSize18,
    );
  }
}