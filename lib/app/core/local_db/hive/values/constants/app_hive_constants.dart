import 'dart:convert';

import 'package:ads_mah_mobile/app/core/env/env_configs.dart';
import 'package:hive/hive.dart';

abstract class AppHiveConstants {
  static const dbVersion = '_v_01';

  static String path = ''; // Will be initialize in Hive.initHiveInAppDirectory()
  static const prefix = ''; // Like 'user_id_boxName'
  static const suffix = dbVersion; // Like 'boxName_dbVersion'
  static final HiveAesCipher encryptionCipher = HiveAesCipher(
    base64Url.decode(
      EnvConfigs.hiveEncryptionKey,
    ),
  );
}
