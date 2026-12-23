import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_storage/get_storage.dart';

import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';

/// Shared setup for widget tests that run the whole app on the mock backend.
class AppTestHarness {
  static late Directory tempDir;

  static Future<void> loadFonts() async {
    Future<void> load(String family, List<String> paths) async {
      final loader = FontLoader(family);
      for (final p in paths) {
        final bytes = File(p).readAsBytesSync();
        loader.addFont(Future.value(ByteData.view(bytes.buffer)));
      }
      await loader.load();
    }

    final cairo = Directory('assets/common/fonts/cairo').listSync().whereType<File>().map((f) => f.path).toList();
    await load('Cairo', cairo);
    final flutterRoot = Platform.environment['FLUTTER_ROOT'] ?? '/tmp/flutter_sdk/flutter';
    await load('MaterialIcons', ['$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf']);
    await load('Roboto', ['$flutterRoot/bin/cache/artifacts/material_fonts/Roboto-Regular.ttf']);
  }

  static void mockChannels() {
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    tempDir = Directory.systemTemp.createTempSync('ads_mah_test');

    messenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (call) async => tempDir.path);
    messenger.setMockMethodCallHandler(const MethodChannel('dev.fluttercommunity.plus/connectivity'), (call) async => ['wifi']);
    messenger.setMockMethodCallHandler(const MethodChannel('dev.fluttercommunity.plus/package_info'), (call) async => {
          'appName': 'Ads Mah',
          'packageName': 'com.adsmah.app',
          'version': '1.0.0',
          'buildNumber': '1',
        });
    messenger.setMockMethodCallHandler(const MethodChannel('dev.fluttercommunity.plus/device_info'), (call) async => {
          'manufacturer': 'Google',
          'model': 'Pixel',
          'version': {'sdkInt': 34, 'release': '14'},
        });
    messenger.setMockMethodCallHandler(const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'), (call) async {
      final file = File('${tempDir.path}/secure.txt');
      final map = <String, String>{};
      if (file.existsSync()) {
        for (final line in file.readAsLinesSync()) {
          final i = line.indexOf('=');
          if (i > 0) map[line.substring(0, i)] = line.substring(i + 1);
        }
      }
      final args = (call.arguments as Map?)?.cast<String, dynamic>() ?? {};
      final key = args['key'] as String?;
      switch (call.method) {
        case 'read':
          return map[key];
        case 'write':
          map[key!] = args['value'] as String;
        case 'delete':
          map.remove(key);
        case 'deleteAll':
          map.clear();
        case 'readAll':
          return map;
        case 'containsKey':
          return map.containsKey(key);
      }
      file.writeAsStringSync(map.entries.map((e) => '${e.key}=${e.value}').join('\n'));
      return null;
    });
  }

  static Future<void> initStorage() async {
    await GetStorage.init(AppConstants.storageToken);
  }
}
