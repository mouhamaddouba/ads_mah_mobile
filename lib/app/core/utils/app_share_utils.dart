import 'package:share_plus/share_plus.dart';

abstract class AppShareUtils {
  static Future<void> share({
    required String value,
  }) async {
    try {
      await Share.share(
        value,
      );
    } catch (error) {
      throw 'Could not share app link: $error';
    }
  }
}
