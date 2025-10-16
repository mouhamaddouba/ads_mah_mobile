import 'package:firebase_core/firebase_core.dart';
import 'package:ads_mah_mobile/app/core/env/enums/flavor_enum.dart';
import 'package:ads_mah_mobile/app/core/env/env_configs.dart';

import '../../../firebase/firebase_options_tarboosh.dart' as firebase_options_tarboosh;
import '../log/app_log_utils.dart';

abstract class FirebaseInitializer {
  static bool _isInitialized = false;

  static Future<bool> init() async {
    if (_isInitialized) {
      return true;
    }

    try {
      FirebaseOptions? options;

      final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

      if (flavor == FlavorEnum.tarboosh) {
        options = firebase_options_tarboosh.DefaultFirebaseOptions.currentPlatform;
      }

      await Firebase.initializeApp(
        options: options,
      );

      _isInitialized = true;

      return true;
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        message: 'Firebase not initialized correctly',
        exception: exception,
        stackTrace: stackTrace,
      );
    }

    return false;
  }
}