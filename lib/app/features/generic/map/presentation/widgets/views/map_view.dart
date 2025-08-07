import 'package:ads_mah_mobile/app/features/generic/map/presentation/providers/map_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/map/app_map_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class MapView extends ConsumerWidget {
  const MapView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      mapControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return Center(
        child: AppProgressWidget(),
      );
    }

    final locationLongitude = ref.watch(
      mapControllerProvider.select(
        (value) => value.locationLongitude,
      ),
    );

    final locationLatitude = ref.watch(
      mapControllerProvider.select(
        (value) => value.locationLatitude,
      ),
    );

    return AppMapWidget(
      locationLongitude: locationLongitude,
      locationLatitude: locationLatitude,
      withRadius: false,
      withEdit: false,
      onChanged: (
        LatLng position,
      ) {
        final controller = ref.read(
          mapControllerProvider.notifier,
        );

        controller.updateLongLat(
          locationLongitude: position.longitude,
          locationLatitude: position.latitude,
        );
      },
    );
  }
}
