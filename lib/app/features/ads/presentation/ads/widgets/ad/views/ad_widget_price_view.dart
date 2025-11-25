import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_format_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class AdWidgetPriceView extends StatelessWidget {
  final double? price;

  const AdWidgetPriceView({
    super.key,
    required this.price,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppTextWidget(
      price == null
          ? context.localization.freeGiveAway
          : '${AppFormatUtils.formatPrice(
              price: price!,
            )} ${context.localization.sp}',
      maxLines: 2,
      fontWeight: FontWeight.w800,
    );
  }
}