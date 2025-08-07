import 'package:ads_mah_mobile/app/core/utils/app_location_utils.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final appPositionProvider = FutureProvider<Position>(
  (ref) async {
    return AppLocationUtils.getCurrentLocationPosition();
  },
);
