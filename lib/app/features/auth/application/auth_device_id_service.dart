import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../core/utils/auth_device_id_utils.dart';

class AuthDeviceIdService {
  final Ref ref;

  late final AppStorage appStorage;

  AuthDeviceIdService({
    required this.ref,
  }) : appStorage = ref.read(
          appStorageProvider,
        );

  Future<void> save({
    required String deviceId,
  }) async {
    await appStorage.writeSecure(
      key: AppStorageKeys.deviceId,
      value: deviceId,
    );

    await AuthDeviceIdUtils.saveInFiles(
      deviceId: deviceId,
    );

    // await AuthDeviceIdUtils.saveInDownloads(
    //   deviceId: deviceId,
    // );
  }

  Future<String> read() async {
    var deviceId = await appStorage.readSecure<String?>(
      key: AppStorageKeys.deviceId,
      defaultValue: null,
    );

    if (deviceId != null) {
      await save(
        deviceId: deviceId,
      );

      return deviceId;
    }

    deviceId = await AuthDeviceIdUtils.readFromFiles();
    if (deviceId != null) {
      await save(
        deviceId: deviceId,
      );

      return deviceId;
    }

    // deviceId = await AuthDeviceIdUtils.readFromDownloads();
    // if (deviceId != null) {
    //   await save(
    //     deviceId: deviceId,
    //   );
    //
    //   return deviceId;
    // }

    deviceId = const Uuid().v4();
    await save(
      deviceId: deviceId,
    );

    return deviceId;
  }
}
