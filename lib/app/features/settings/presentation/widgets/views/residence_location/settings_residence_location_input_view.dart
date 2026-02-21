import 'package:ads_mah_mobile/app/features/generic/location_selector/domain/entities/location_models.dart';
import 'package:ads_mah_mobile/app/features/generic/location_selector/presentation/widgets/location_selector_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/settings_controller_provider.dart';

class SettingsResidenceLocationInputView extends ConsumerWidget {
  const SettingsResidenceLocationInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final state = ref.watch(settingsControllerProvider);

    return LocationSelectorWidget(
      isVertical: true,
      initialSelection: LocationSelection(
        governorate: state.user.governorate,
        city: state.user.city,
        area: state.user.area,
      ),
      onChanged: (selection) {
        ref.read(settingsControllerProvider.notifier).updateLocationSelection(
              selection: selection,
            );
      },
    );
  }
}
