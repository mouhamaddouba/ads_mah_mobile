import '../../log/app_log_utils.dart';
import 'fcm_utils.dart';

abstract class FcmInitializer {
  static Future<void> init() async {
    final isInitialized = await _initialize();
    if (!isInitialized) {
      return;
    }
  }

  static Future<bool> _initialize() async {
    try {
      await FcmUtils.init();

      return true;
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        message: 'FCM not initialized correctly',
        exception: exception,
        stackTrace: stackTrace,
      );
    }

    return false;
  }
}
