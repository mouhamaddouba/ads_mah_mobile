import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_format_utils.dart';
import 'package:flutter/material.dart';

class AdPriceWidget extends StatelessWidget {
  final int? price;

  const AdPriceWidget({
    super.key,
    required this.price,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    return Text.rich(
      TextSpan(
        children: price == null
            ? [
                TextSpan(text: context.localization.freeGiveAway),
              ]
            : [
                TextSpan(
                  text: AppFormatUtils.formatPrice(
                    price: price!,
                  ),
                ),
                TextSpan(
                  text: ' ${context.localization.sp}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: scheme.primary.withValues(alpha: 0.7),
                  ),
                ),
              ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: scheme.primary,
        height: 1.3,
      ),
    );
  }
}