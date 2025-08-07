import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/utils/app_location_utils.dart';

import 'ui/map_ui_state.dart';

class MapController extends AutoDisposeNotifier<MapUiState> {
  @override
  MapUiState build() {
    ///region Lifecycle

    final state = _onInit();

    ref.onResume(
      () {
        _onResume();
      },
    );

    ref.onCancel(
      () {
        _onCancel();
      },
    );

    ref.onDispose(
      () {
        _onDispose();
      },
    );

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle

  MapUiState _onInit() => const MapUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required double? locationLongitude,
    required double? locationLatitude,
  }) async {
    if (locationLongitude != null && locationLatitude != null) {
      state = state.copyWith(
        locationLongitude: locationLongitude,
        locationLatitude: locationLatitude,
        isLoading: false,
      );

      return;
    }

    final currentPosition = await AppLocationUtils.getCurrentLocationPosition();

    final longitude = currentPosition.longitude;
    final latitude = currentPosition.latitude;

    state = state.copyWith(
      locationLongitude: longitude,
      locationLatitude: latitude,
      isLoading: false,
    );
  }

  void updateLongLat({
    required double locationLongitude,
    required double locationLatitude,
  }) {
    state = state.copyWith(
      locationLongitude: locationLongitude,
      locationLatitude: locationLatitude,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
