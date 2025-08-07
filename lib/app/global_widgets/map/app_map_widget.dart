import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/riverpod/app_async_value_widget.dart';
import 'package:ads_mah_mobile/app/providers/app_position_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../features/generic/map/core/values/constants/map_constants.dart';

final styleProvider = FutureProvider<String>(
  (ref) async {
    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    if (isDarkMode) {
      return await rootBundle.loadString(
        AppAssets.darkMapStyle,
      );
    }

    return await rootBundle.loadString(
      AppAssets.lightMapStyle,
    );
  },
);

class AppMapWidget extends HookConsumerWidget {
  final double? locationLongitude;
  final double? locationLatitude;
  final double height;
  final bool withRadius;
  final bool withEdit;

  final ValueChanged<LatLng>? onChanged;

  final bool compassEnabled;
  final bool mapToolbarEnabled;
  final bool rotateGesturesEnabled;
  final bool scrollGesturesEnabled;
  final bool zoomControlsEnabled;
  final bool zoomGesturesEnabled;
  final bool liteModeEnabled;
  final bool tiltGesturesEnabled;
  final bool fortyFiveDegreeImageryEnabled;
  final bool myLocationEnabled;
  final bool myLocationButtonEnabled;
  final bool indoorViewEnabled;
  final bool trafficEnabled;
  final bool buildingsEnabled;

  const AppMapWidget({
    super.key,
    required this.locationLongitude,
    required this.locationLatitude,
    this.height = AppDimensions.height200,
    this.withRadius = true,
    this.withEdit = true,
    this.onChanged,
    this.compassEnabled = true,
    this.mapToolbarEnabled = false,
    this.rotateGesturesEnabled = true,
    this.scrollGesturesEnabled = true,
    this.zoomControlsEnabled = true,
    this.zoomGesturesEnabled = true,
    this.liteModeEnabled = false,
    this.tiltGesturesEnabled = true,
    this.fortyFiveDegreeImageryEnabled = false,
    this.myLocationEnabled = true,
    this.myLocationButtonEnabled = false,
    this.indoorViewEnabled = false,
    this.trafficEnabled = false,
    this.buildingsEnabled = true,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final longitudeState = useState<double>(
      locationLongitude ?? 0.0,
    );
    final latitudeState = useState<double>(
      locationLatitude ?? 0.0,
    );

    final mapControllerState = useState<GoogleMapController?>(
      null,
    );

    useEffect(
      () {
        longitudeState.value = locationLongitude ?? 0.0;
        latitudeState.value = locationLatitude ?? 0.0;

        _animateCameraToPosition(
          latitude: latitudeState.value,
          longitude: longitudeState.value,
          zoom: MapConstants.zoom,
          mapControllerState: mapControllerState,
        );

        return () {};
      },
      [
        locationLongitude,
        locationLatitude,
      ],
    );

    if (longitudeState.value != 0.0 || latitudeState.value != 0.0) {
      final initialCameraPosition = CameraPosition(
        target: LatLng(
          latitudeState.value,
          longitudeState.value,
        ),
        zoom: MapConstants.zoom,
      );

      return _getMapWidget(
        context: context,
        ref: ref,
        initialCameraPosition: initialCameraPosition,
        longitudeState: longitudeState,
        latitudeState: latitudeState,
        mapControllerState: mapControllerState,
      );
    }

    final positionAsyncValue = ref.watch(
      appPositionProvider,
    );

    return AppAsyncValueWidget(
      value: positionAsyncValue,
      data: (
        Position data,
      ) {
        AppFunctionUtils.delay(
          callback: () {
            if (longitudeState.value == 0.0 || latitudeState.value == 0.0) {
              _updateLocation(
                newLongitude: data.longitude,
                newLatitude: data.latitude,
                zoom: MapConstants.zoom,
                longitudeState: longitudeState,
                latitudeState: latitudeState,
                mapControllerState: mapControllerState,
                onChanged: onChanged,
              );
            }
          },
        );

        final initialCameraPosition = CameraPosition(
          target: LatLng(
            data.latitude,
            data.longitude,
          ),
          zoom: MapConstants.zoom,
        );

        return _getMapWidget(
          context: context,
          ref: ref,
          initialCameraPosition: initialCameraPosition,
          longitudeState: longitudeState,
          latitudeState: latitudeState,
          mapControllerState: mapControllerState,
        );
      },
    );
  }

  Widget _getMapWidget({
    required BuildContext context,
    required WidgetRef ref,
    required CameraPosition initialCameraPosition,
    required ValueNotifier<double> longitudeState,
    required ValueNotifier<double> latitudeState,
    required ValueNotifier<GoogleMapController?> mapControllerState,
  }) {
    final styleAsyncValue = ref.watch(
      styleProvider,
    );

    return SizedBox(
      height: height,
      child: ClipRRect(
        borderRadius: !withRadius
            ? BorderRadius.zero
            : BorderRadiusDirectional.all(
                Radius.circular(
                  AppDimensions.radius08,
                ),
              ),
        child: Stack(
          children: [
            // Map
            AppAsyncValueWidget(
              value: styleAsyncValue,
              data: (
                String style,
              ) {
                return GoogleMap(
                  style: style,
                  initialCameraPosition: initialCameraPosition,
                  mapType: MapType.normal,
                  compassEnabled: compassEnabled,
                  mapToolbarEnabled: mapToolbarEnabled,
                  rotateGesturesEnabled: rotateGesturesEnabled,
                  scrollGesturesEnabled: scrollGesturesEnabled,
                  zoomControlsEnabled: zoomControlsEnabled,
                  zoomGesturesEnabled: zoomGesturesEnabled,
                  liteModeEnabled: liteModeEnabled,
                  tiltGesturesEnabled: tiltGesturesEnabled,
                  fortyFiveDegreeImageryEnabled: fortyFiveDegreeImageryEnabled,
                  myLocationEnabled: myLocationEnabled,
                  myLocationButtonEnabled: myLocationButtonEnabled,
                  indoorViewEnabled: indoorViewEnabled,
                  trafficEnabled: trafficEnabled,
                  buildingsEnabled: buildingsEnabled,
                  markers: {
                    Marker(
                      markerId: MarkerId(
                        Uuid().v4(),
                      ),
                      position: LatLng(
                        initialCameraPosition.target.latitude,
                        initialCameraPosition.target.longitude,
                      ),
                    ),
                  },
                  onMapCreated: (
                    GoogleMapController mapController,
                  ) {
                    mapControllerState.value = mapController;
                  },
                  onTap: onChanged,
                );
              },
            ),

            // Edit button
            if (withEdit)
              PositionedDirectional(
                end: AppDimensions.marginOrPadding06,
                top: AppDimensions.marginOrPadding06,
                child: AppIconButtonWidget(
                  iconData: Icons.edit_outlined,
                  color: context.theme.colorScheme.primary,
                  backgroundColor: context.theme.colorScheme.surface.applyOpacity(
                    value: AppConstants.opacity_07,
                  ),
                  onTap: () async {
                    final result = await context.pushNamed<Map<String, dynamic>>(
                      AppRouterEnum.map.name,
                      extra: {
                        AppRouterKeys.locationLongitude: longitudeState.value,
                        AppRouterKeys.locationLatitude: latitudeState.value,
                      },
                    );

                    if (result != null) {
                      final newLongitude = result[AppRouterKeys.locationLongitude] as double?;
                      final newLatitude = result[AppRouterKeys.locationLatitude] as double?;

                      if (newLongitude != null && newLatitude != null) {
                        _updateLocation(
                          newLongitude: newLongitude,
                          newLatitude: newLatitude,
                          zoom: MapConstants.zoom,
                          longitudeState: longitudeState,
                          latitudeState: latitudeState,
                          mapControllerState: mapControllerState,
                          onChanged: onChanged,
                        );
                      }
                    }
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _updateLocation({
    required double newLongitude,
    required double newLatitude,
    required double zoom,
    required ValueNotifier<double> longitudeState,
    required ValueNotifier<double> latitudeState,
    required ValueNotifier<GoogleMapController?> mapControllerState,
    required ValueChanged<LatLng>? onChanged,
  }) {
    longitudeState.value = newLongitude;
    latitudeState.value = newLatitude;

    _animateCameraToPosition(
      latitude: latitudeState.value,
      longitude: longitudeState.value,
      zoom: zoom,
      mapControllerState: mapControllerState,
    );

    onChanged?.call(
      LatLng(
        latitudeState.value,
        longitudeState.value,
      ),
    );
  }

  Future<void> _animateCameraToPosition({
    required double latitude,
    required double longitude,
    required double zoom,
    required ValueNotifier<GoogleMapController?> mapControllerState,
  }) async {
    final cameraPosition = CameraPosition(
      target: LatLng(
        latitude,
        longitude,
      ),
      zoom: zoom,
    );

    await mapControllerState.value?.animateCamera(
      CameraUpdate.newCameraPosition(
        cameraPosition,
      ),
    );
  }

// Future<void> _goToCurrentUserLocation(
//   ValueNotifier<GoogleMapController?> mapControllerState,
// ) async {
//   try {
//     final Position position = await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high,
//     );
//     _animateCameraToPosition(
//       latitude: position.latitude,
//       longitude: position.longitude,
//       zoom: MapConstants.zoom,
//       mapControllerState: mapControllerState,
//     );
//   } catch (e) {}
// }
}
