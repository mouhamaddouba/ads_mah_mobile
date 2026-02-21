import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/providers/publish_ad_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/generic/location_selector/presentation/widgets/location_selector_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PublishAdStep04AddressView extends HookConsumerWidget {
  const PublishAdStep04AddressView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final addressSelection = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.addressSelection,
      ),
    );

    return LocationSelectorWidget(
      initialSelection: addressSelection,
      onChanged: (selection) {
        ref
            .read(
              publishAdControllerProvider.notifier,
            )
            .updateAddressSelection(
              selection: selection,
            );
      },
      isRequired: true,
      isVertical: true,
    );
  }
}
