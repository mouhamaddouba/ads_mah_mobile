import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads_filter/providers/ads_filter_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/generic/location_selector/presentation/widgets/location_selector_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AdsFilterAddressView extends HookConsumerWidget {
  const AdsFilterAddressView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final addressSelection = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.addressSelection,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.address,
      valueWidget: LocationSelectorWidget(
        initialSelection: addressSelection,
        onChanged: (selection) {
          ref.read(adsFilterControllerProvider.notifier).updateAddressSelection(
                selection: selection,
              );
        },
        isRequired: false, // Optional for filter
        isVertical: true, // Vertical layout for better UX
      ),
    );
  }
}
