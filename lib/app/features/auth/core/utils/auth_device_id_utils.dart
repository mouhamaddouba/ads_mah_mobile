import 'dart:io';

import 'package:ads_mah_mobile/app/core/env/env_configs.dart';
import 'package:ads_mah_mobile/app/core/utils/app_permissions_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/encryption/app_protection_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_file_utils.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:permission_handler/permission_handler.dart';

abstract class AuthDeviceIdUtils {
  static Future<void> saveInFiles({
    required String deviceId,
  }) async {
    final appDirectoryPath = AppFileUtils.appDirectoryPath;

    final file = File(
      '$appDirectoryPath/${AppConstants.deviceIdFileToken}',
    );

    final isExist = await file.exists();

    if (!isExist) {
      await file.create(
        recursive: true,
      );
    }

    final encryptedDeviceId = AppProtectionUtils.processString(
      key: await deviceEncryptionKey(),
      iv: await deviceEncryptionIv(),
      value: deviceId,
      isEncryption: true,
    );

    await file.writeAsString(
      encryptedDeviceId,
    );
  }

  static Future<String?> readFromFiles() async {
    final appDirectoryPath = AppFileUtils.appDirectoryPath;

    final file = File(
      '$appDirectoryPath/${AppConstants.deviceIdFileToken}',
    );

    final isExist = await file.exists();

    if (isExist) {
      final encryptedDeviceId = await file.readAsString();

      final decryptedDeviceId = AppProtectionUtils.processString(
        key: await deviceEncryptionKey(),
        iv: await deviceEncryptionIv(),
        value: encryptedDeviceId,
        isEncryption: false,
      );

      return decryptedDeviceId;
    }

    return null;
  }

  static Future<void> saveInDownloads({
    required String deviceId,
  }) async {
    final isGranted = await AppPermissionsUtils.requestPermissions(
      permissions: [
        Permission.manageExternalStorage,
      ],
    );

    if (!isGranted) {
      return;
    }

    final downloadsDirectoryPath = await AppFileUtils.getDownloadsDirectoryPath();

    final file = File(
      '$downloadsDirectoryPath/${AppConstants.deviceIdFileToken}',
    );

    final isExist = await file.exists();

    if (!isExist) {
      await file.create(
        recursive: true,
      );
    }

    final encryptedDeviceId = AppProtectionUtils.processString(
      key: await deviceEncryptionKey(),
      iv: await deviceEncryptionIv(),
      value: deviceId,
      isEncryption: true,
    );

    await file.writeAsString(
      encryptedDeviceId,
    );
  }

  static Future<String?> readFromDownloads() async {
    final isGranted = await AppPermissionsUtils.requestPermissions(
      permissions: [
        Permission.manageExternalStorage,
      ],
    );

    if (!isGranted) {
      return null;
    }

    final downloadsDirectoryPath = await AppFileUtils.getDownloadsDirectoryPath();

    final file = File(
      '$downloadsDirectoryPath/${AppConstants.deviceIdFileToken}',
    );

    final isExist = await file.exists();

    if (isExist) {
      final encryptedDeviceId = await file.readAsString();

      final decryptedDeviceId = AppProtectionUtils.processString(
        key: await deviceEncryptionKey(),
        iv: await deviceEncryptionIv(),
        value: encryptedDeviceId,
        isEncryption: false,
      );

      return decryptedDeviceId;
    }

    return null;
  }

  static Future<String> deviceEncryptionKey() async => EnvConfigs.deviceIdKey;

  static Future<String> deviceEncryptionIv() async => EnvConfigs.deviceIdIv;
}
