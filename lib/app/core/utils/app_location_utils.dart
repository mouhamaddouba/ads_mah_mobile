import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_strings.dart';
import 'package:geolocator/geolocator.dart';

import '../error/failures.dart';
import 'app_platform_utils.dart';

abstract class AppLocationUtils {
  static Future<Position> getCurrentLocationPosition() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return Future.error(
        LocationFailure(
          message: AppStrings.locationServicesDisabled.tr,
        ),
      );
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error(
          LocationFailure(
            message: AppPlatformUtils.isPlatformWindows ? AppStrings.locationEnableWindows.tr : AppStrings.locationPermissionsDenied.tr,
          ),
        );
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        LocationFailure(
          message: AppStrings.locationPermissionsDenied4Ever.tr,
        ),
      );
    }

    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.best,
        ),
      );
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        exception: exception,
        stackTrace: stackTrace,
      );

      return Future.error(
        LocationFailure(
          message: AppStrings.locationFailure.tr,
        ),
      );
    }
  }
}
