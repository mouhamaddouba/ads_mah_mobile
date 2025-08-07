import 'package:ads_mah_mobile/app/features/auth/application/auth_device_id_service.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final authDeviceIdServiceProvider = Provider.autoDispose<AuthDeviceIdService>(
  (ref) {
    return AuthDeviceIdService(
      ref: ref,
    );
  },
);
