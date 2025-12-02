import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_type_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_selectable_options_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AdsFilterAdTypeInputView extends ConsumerWidget {
  const AdsFilterAdTypeInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedAdTypesFilter = ref.watch(
      adsControllerProvider.select(
        (value) => value.selectedAdTypesFilter,
      ),
    );

    return AppCustomSelectableOptionsWidget<AdTypeEnum>(
      values: AdTypeEnum.values.toSet(),
      selectedValues: selectedAdTypesFilter,
      valueTitles: [
        context.localization.supply,
        context.localization.demand,
      ],
      onChanged: (
        AdTypeEnum value,
      ) {
        final controller = ref.read(
          adsControllerProvider.notifier,
        );
        controller.updateSelectedAdTypesFilter(
          adType: value,
        );
      },
    );
  }
}