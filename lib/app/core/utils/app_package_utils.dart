import 'package:package_info_plus/package_info_plus.dart';

abstract class AppPackageUtils {
  static Future<String> get version async {
    final packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.version;
  }

  static Future<String> get packageName async {
    final packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.packageName;
  }

  static Future<bool> isValidPackage({
    required String packageName,
  }) async {
    final packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.packageName == packageName;
  }
}
