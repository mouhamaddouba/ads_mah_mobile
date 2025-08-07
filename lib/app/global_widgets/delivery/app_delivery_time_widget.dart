import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/delivery_info.dart';
import 'package:ads_mah_mobile/app/providers/app_global_words_translation_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../features/settings/providers/settings_service_provider.dart';
import '../app_icon_widget.dart';
import '../app_text_widget.dart';

class AppDeliveryTimeWidget extends ConsumerWidget {
  final DeliveryInfo? deliveryInfo;
  final Color? color;

  const AppDeliveryTimeWidget({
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

    final timeUnit = ref.watch(
      appGlobalWordsTranslationProvider(generalSettings.unitsInfo.timeUnit),
    );

    final deliveryTime = '${deliveryInfo?.deliveryTime.round().toString() ?? '0'} $timeUnit';

    return AppTextWidget(
      deliveryTime,
      textColor: color ?? context.theme.colorScheme.onPrimary,
      fontSize: context.theme.textTheme.titleMedium!.fontSize!,
      fontWeight: FontWeight.bold,
      isFlexible: true,
      prefix: AppIconWidget(
        iconData: Icons.watch_later_outlined,
        size: AppDimensions.iconSize18,
        color: color ?? context.theme.colorScheme.onPrimary,
        onTap: () {},
      ),
    );
  }
}
