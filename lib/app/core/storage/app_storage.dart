import 'dart:convert';

import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_storage/get_storage.dart';

import '../log/app_log_utils.dart';
import '../values/constants/app_constants.dart';

part 'app_storage_keys.dart';

@immutable
class AppStorage {
  static AppStorage? _instance;

  late final GetStorage _appStorage;
  late final FlutterSecureStorage _appSecuredStorage;

  AppStorage._()
      : _appStorage = GetStorage(
          AppConstants.storageToken,
        ),
        _appSecuredStorage = const FlutterSecureStorage(
            // aOptions: AndroidOptions(
            //   encryptedSharedPreferences: true,
            //   sharedPreferencesName: AppConstants.securedStorageToken,
            //   preferencesKeyPrefix: AppConstants.appToken,
            // ),
            );

  static AppStorage getInstance() {
    _instance ??= AppStorage._();

    return _instance!;
  }

  ///region Functions

  T read<T>({
    required String key,
    required T defaultValue,
  }) {
    assert(
      !AppStorageKeys.securedKeys.contains(
        key,
      ),
      'Warning: Do not use this method for secured keys, use the [Secure] method for ${AppStorageKeys.securedKeys.toString()}.',
    );

    return _appStorage.read<T>(
          key,
        ) ??
        defaultValue;
  }

  Future<void> write<T>({
    required String key,
    required T value,
  }) async {
    assert(
      !AppStorageKeys.securedKeys.contains(
        key,
      ),
      'Warning: Do not use this method for secured keys, use the [Secure] method for ${AppStorageKeys.securedKeys.toString()}.',
    );

    await _appStorage.write(
      key,
      value,
    );
  }

  Future<void> removeAll() async => await _appStorage.erase();

  Future<void> remove({
    required String key,
  }) async {
    assert(
      !AppStorageKeys.securedKeys.contains(
        key,
      ),
      'Warning: Do not use this method for secured keys, use the [Secure] method for ${AppStorageKeys.securedKeys.toString()}.',
    );

    await _appStorage.remove(
      key,
    );
  }

  Map<String, dynamic> readAll({
    required List<String> keys,
  }) {
    Map<String, dynamic> resultMap = {};
    for (String key in keys) {
      dynamic value = _appStorage.read<dynamic>(
        key,
      );

      if (value != null) {
        resultMap[key] = value;
      }
    }
    return resultMap;
  }

  Future<void> writeAll({
    required Map<String, dynamic> keyValues,
  }) async {
    for (MapEntry<String, dynamic> entry in keyValues.entries) {
      await write(
        key: entry.key,
        value: entry.value,
      );
    }
  }

  Future<T> readSecure<T>({
    required String key,
    required T defaultValue,
  }) async {
    assert(
      AppStorageKeys.securedKeys.contains(
        key,
      ),
      'Warning: Do not use this method for NON secured keys, use the regular method instead.',
    );

    final storedValue = await _appSecuredStorage.read(
          key: key,
        ) ??
        '';

    if (storedValue.isEmpty) {
      return defaultValue;
    }

    try {
      final decodedValue = jsonDecode(
        storedValue,
      );

      return (decodedValue ?? defaultValue) as T;
    } catch (e) {
      AppLogUtils.errorLog(
        message: 'Failed to cast value to type T',
        exception: e,
      );

      return defaultValue;
    }
  }

  Future<void> writeSecure<T>({
    required String key,
    required T value,
  }) async {
    assert(
      AppStorageKeys.securedKeys.contains(
        key,
      ),
      'Warning: Do not use this method for NON secured keys, use the regular method instead.',
    );

    final encodedValue = jsonEncode(
      value,
    );

    await _appSecuredStorage.write(
      key: key,
      value: encodedValue,
    );
  }

  Future<void> removeSecure({
    required String key,
  }) async {
    assert(
      AppStorageKeys.securedKeys.contains(
        key,
      ),
      'Warning: Do not use this method for NON secured keys, use the regular method instead.',
    );

    await _appSecuredStorage.delete(
      key: key,
    );
  }

  Future<void> removeAllSecure() async => await _appSecuredStorage.deleteAll();

  Future<Map<String, dynamic>> readAllSecure({
    required List<String> keys,
  }) async {
    Map<String, dynamic> resultMap = {};
    for (String key in keys) {
      var value = await readSecure(
        key: key,
        defaultValue: null,
      );

      if (value != null) {
        resultMap[key] = value;
      }
    }
    return resultMap;
  }

  Future<void> writeAllSecure({
    required Map<String, dynamic> keyValues,
  }) async {
    for (final entry in keyValues.entries) {
      await writeSecure(
        key: entry.key,
        value: entry.value,
      );
    }
  }

  Future<bool> containsKeySecure({
    required String key,
  }) async {
    return _appSecuredStorage.containsKey(
      key: key,
    );
  }

  ///endregion Functions
}
