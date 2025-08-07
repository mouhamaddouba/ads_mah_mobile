import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/delivery_info.dart';
import 'package:ads_mah_mobile/app/providers/app_global_words_translation_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../features/settings/providers/settings_service_provider.dart';
import '../app_icon_widget.dart';
import '../app_value_currency_widget.dart';

class AppDeliveryCostWidget extends ConsumerWidget {
  final DeliveryInfo? deliveryInfo;
  final Color? color;

  const AppDeliveryCostWidget({
    super.key,
    this.deliveryInfo,
    this.color,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final generalSettings = settingsService.general;

    var deliveryCost = deliveryInfo?.deliveryCost.round().toString() ?? '0.0';

    final isDeliveryCostZero = double.parse(deliveryCost) == 0.0;

    if (isDeliveryCostZero) {
      deliveryCost = context.localization.free;
    }

    final costUnit = ref.watch(
      appGlobalWordsTranslationProvider(
        generalSettings.unitsInfo.costUnit,
      ),
    );

    return Row(
      children: [
        // Icon
        AppIconWidget(
          iconData: Icons.delivery_dining_outlined,
          size: AppDimensions.iconSize20,
          color: color ?? context.theme.colorScheme.onPrimary,
          onTap: () {},
        ).addMargin(
          end: AppDimensions.marginOrPadding08,
        ),

        // Delivery cost
        AppValueCurrencyWidget(
          value: deliveryCost.toString(),
          valueColor: color ?? context.theme.colorScheme.onPrimary,
          valueFontSize: context.theme.textTheme.titleMedium!.fontSize!,
          valueFontWeight: FontWeight.bold,
          showCurrency: !isDeliveryCostZero == true,
          currency: costUnit,
          currencyColor: color ?? context.theme.colorScheme.onPrimary,
          currencyFontSize: context.theme.textTheme.titleSmall!.fontSize!,
          currencyFontWeight: FontWeight.bold,
        ),
      ],
    );
  }
}
