import 'package:ads_mah_mobile/app/features/generic/location_selector/domain/entities/location_models.dart';
import 'package:ads_mah_mobile/app/features/generic/location_selector/presentation/widgets/location_selector_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/register_controller_provider.dart';

class RegisterStep04ResidenceLocationView extends HookConsumerWidget {
  const RegisterStep04ResidenceLocationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final locationSelection = ref.watch(
      registerControllerProvider.select(
        (value) => value.locationSelection,
      ),
    );

    return LocationSelectorWidget(
      initialSelection: locationSelection,
      isRequired: true,
      isVertical: true,
      onChanged: (
        LocationSelection selection,
      ) {
        ref
            .read(
              registerControllerProvider.notifier,
            )
            .updateLocationSelection(
              selection: selection,
            );
      },
    );
  }
}
