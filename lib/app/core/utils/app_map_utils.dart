import 'package:ads_mah_mobile/app/core/env/env_configs.dart';

abstract class AppMapUtils {
  // static String generateMapStaticImageUrl({
  //   // required double longitude,
  //   // required double latitude,
  //   required int zoom,
  //   required int width,
  //   required int height,
  //   required List<Map<String, dynamic>>? markers,
  // }) {
  //   var url = "https://maps.googleapis.com/maps/api/staticmap?"
  //   // "center=$latitude,$longitude"
  //       "&zoom=$zoom"
  //       "&size=${width}x$height"
  //       "&maptype=roadmap"
  //       "&key=${EnvConfigs.googleMapApiKey}";
  //
  //   if (markers != null && markers.isNotEmpty) {
  //     for (final marker in markers) {
  //       String markerString = "&markers=";
  //       if (marker['size'] != null) {
  //         markerString += "${marker['size']}|";
  //       }
  //       if (marker['color'] != null) {
  //         markerString += "${marker['color']}|";
  //       }
  //       if (marker['label'] != null) {
  //         markerString += "${marker['label']}|";
  //       }
  //       markerString += "${marker['latitude']},${marker['longitude']}";
  //       url += markerString;
  //     }
  //   }
  //   return url;
  // }
  static String generateMapStaticImageUrl({
    required double longitude,
    required double latitude,
    required int zoom,
    required int width,
    required int height,
    List<Map<String, dynamic>>? markers,
  }) {
    final center = markers == null ? "$latitude,$longitude" : "";

    String url = "https://maps.googleapis.com/maps/api/staticmap?"
        "center=$center"
        "&zoom=$zoom"
        "&size=${width}x$height"
        "&maptype=roadmap"
        "&key=${EnvConfigs.googleMapApiKey}";

    if (markers != null && markers.isNotEmpty) {
      for (final marker in markers) {
        String markerString = "&markers=";
        if (marker['size'] != null) {
          markerString += "${marker['size']}|";
        }
        if (marker['color'] != null) {
          markerString += "${marker['color']}|";
        }
        if (marker['label'] != null) {
          markerString += "${marker['label']}|";
        }
        markerString += "${marker['latitude']},${marker['longitude']}";
        url += markerString;
      }
    }

    return url;
  }
}
