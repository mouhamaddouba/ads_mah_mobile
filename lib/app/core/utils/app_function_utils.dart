import 'package:flutter/material.dart';

import '../values/constants/app_constants.dart';

abstract class AppFunctionUtils {
  // static Future<Null> delay({
  //   required void Function() callback,
  //   Duration duration = AppConstants.buildDelayDuration,
  // }) =>
  //     Future.delayed(
  //       duration,
  //       () {
  //         callback.call();
  //       },
  //     );

  static Future<void> delay({
    required void Function() callback,
    Duration duration = AppConstants.buildDelayDuration,
  }) async {
    WidgetsBinding.instance.addPostFrameCallback(
      (Duration timeStamp) {
        callback.call();
      },
    );
  }
}
