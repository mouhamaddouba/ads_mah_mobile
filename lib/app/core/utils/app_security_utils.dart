import 'package:dartz/dartz.dart';

abstract class AppSecurityUtils {
  static Future<Tuple2<bool, bool>> checkSecurity() async {
    return Tuple2(
      false,
      false,
    );
  }
}
