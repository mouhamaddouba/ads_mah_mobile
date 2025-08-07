import 'dart:convert';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';

abstract class AppDeviceInfoUtils {
  static Future<bool> isPhysicalDevice() async {
    final deviceInfoPlugin = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      final androidInfo = await deviceInfoPlugin.androidInfo;
      return androidInfo.isPhysicalDevice;
    }

    if (Platform.isIOS) {
      final iosInfo = await deviceInfoPlugin.iosInfo;
      return iosInfo.isPhysicalDevice;
    }

    return false;
  }

  static Future<Map<String, dynamic>> getDeviceInfo() async {
    var deviceInfoData = <String, dynamic>{};

    final deviceInfoPlugin = DeviceInfoPlugin();

    try {
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfoPlugin.androidInfo;
        deviceInfoData = _readAndroidBuildData(
          data: androidInfo,
        );
      }

      if (Platform.isIOS) {
        final iosInfo = await deviceInfoPlugin.iosInfo;
        deviceInfoData = _readIosDeviceInfo(
          data: iosInfo,
        );
      }
    } catch (exception) {
      'Failed to get device info: $exception'.log();

      deviceInfoData['Exception'] = exception.toString();
    }

    return deviceInfoData;
  }

  static Future<String> getEncodedDeviceInfo() async {
    var deviceInfoData = <String, dynamic>{};

    final deviceInfoPlugin = DeviceInfoPlugin();

    try {
      deviceInfoData = (await deviceInfoPlugin.deviceInfo).data;
    } catch (exception) {
      'Failed to get device info: $exception'.log();

      deviceInfoData['Exception'] = exception.toString();
    }

    final encodedDeviceInfo = jsonEncode(
      deviceInfoData,
    );

    return encodedDeviceInfo;
  }

  static Map<String, dynamic> _readAndroidBuildData({
    required AndroidDeviceInfo data,
  }) {
    return <String, dynamic>{
      'version.securityPatch': data.version.securityPatch,
      'version.sdkInt': data.version.sdkInt,
      'version.release': data.version.release,
      'version.previewSdkInt': data.version.previewSdkInt,
      'version.incremental': data.version.incremental,
      'version.codename': data.version.codename,
      'version.baseOS': data.version.baseOS,
      'board': data.board,
      'bootloader': data.bootloader,
      'brand': data.brand,
      'device': data.device,
      'display': data.display,
      'fingerprint': data.fingerprint,
      'hardware': data.hardware,
      'host': data.host,
      'id': data.id,
      'manufacturer': data.manufacturer,
      'model': data.model,
      'product': data.product,
      'supported32BitAbis': data.supported32BitAbis,
      'supported64BitAbis': data.supported64BitAbis,
      'supportedAbis': data.supportedAbis,
      'tags': data.tags,
      'type': data.type,
      'isPhysicalDevice': data.isPhysicalDevice,
      'systemFeatures': data.systemFeatures,
    };
  }

  static Map<String, dynamic> _readIosDeviceInfo({
    required IosDeviceInfo data,
  }) {
    return <String, dynamic>{
      'name': data.name,
      'systemName': data.systemName,
      'systemVersion': data.systemVersion,
      'model': data.model,
      'localizedModel': data.localizedModel,
      'identifierForVendor': data.identifierForVendor,
      'isPhysicalDevice': data.isPhysicalDevice,
      'utsname.sysname:': data.utsname.sysname,
      'utsname.nodename:': data.utsname.nodename,
      'utsname.release:': data.utsname.release,
      'utsname.version:': data.utsname.version,
      'utsname.machine:': data.utsname.machine,
    };
  }
}
