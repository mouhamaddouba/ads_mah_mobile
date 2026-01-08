import 'dart:async';

import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/values/constants/auth_constants.dart';

final authPeriodicUpdateProvider = NotifierProvider<_AuthPeriodicUpdate, bool>(
  () {
    return _AuthPeriodicUpdate();
  },
);

class _AuthPeriodicUpdate extends Notifier<bool> {
  @override
  bool build() {
    return false;
  }

  void start() {
    if (state) {
      return;
    }

    Timer.periodic(
      const Duration(
        seconds: AuthConstants.userPeriodicUpdateIntervalSeconds,
      ),
      (
        Timer timer,
      ) async {
        final authService = ref.read(
          authServiceProvider,
        );

        final isGuest = authService.isGuest;
        if (isGuest) {
          return;
        }

        await authService.userFromApiOnly;
        await authService.updateLastSeenStatus();
      },
    );

    state = true;
  }
}
