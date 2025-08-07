import 'package:ads_mah_mobile/app/core/env/env_configs.dart';
import 'package:ads_mah_mobile/app/core/env/env_configs_keys.dart';
import 'package:ads_mah_mobile/app/core/notifications/fcm/fcm_initializer.dart';
import 'package:ads_mah_mobile/app/core/utils/app_package_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'app.dart';
import 'app/core/firebase/firebase_crashlytics_utils.dart';
import 'app/core/firebase/firebase_initializer.dart';
import 'app/core/notifications/notifications_initializer.dart';
import 'app/core/values/constants/app_constants.dart';
import 'observers/providers_observers.dart';

Future<void> main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(
    widgetsBinding: widgetsBinding,
  );

  await _initializeEnvironment();

  await _checkPackage();

  await FirebaseInitializer.init();
  await FirebaseCrashlyticsUtils.init();
  await NotificationsInitializer.init();
  await FcmInitializer.init();

  // Remove # from url in browser
  usePathUrlStrategy();

  await _initStorage();

  // NoScreenshot.instance.screenshotOff();

  FlutterNativeSplash.remove();

  runApp(
    ProviderScope(
      observers: [
        ProvidersObservers(),
      ],
      child: const App(),
    ),
  );
}

Future<void> _initStorage() async {
  await GetStorage.init(
    AppConstants.storageToken,
  );
}

Future<void> _initializeEnvironment() async {
  const flavor = String.fromEnvironment(
    EnvConfigsKeys.flavor,
  );

  const env = String.fromEnvironment(
    EnvConfigsKeys.env,
  );

  EnvConfigs.initialize(
    currentFlavor: flavor,
    currentEnv: env,
  );
}

Future<void> _checkPackage() async {
  final package = EnvConfigs.package;
  final isValidPackageName = await AppPackageUtils.isValidPackage(
    packageName: package,
  );

  if (!isValidPackageName) {
    throw Exception(
      'IPN',
    );
  }
}
