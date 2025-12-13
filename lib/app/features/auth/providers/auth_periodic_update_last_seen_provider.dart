import 'dart:async';

import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/values/constants/auth_constants.dart';

final authPeriodicUpdateLastSeenProvider = NotifierProvider<_AuthPeriodicUpdateLastSeen, bool>(
  () {
    return _AuthPeriodicUpdateLastSeen();
  },
);

class _AuthPeriodicUpdateLastSeen extends Notifier<bool> {
  @override
  bool build() {
    return false;
  }

  void start() {
    if (state) {
      return;
    }

    final authService = ref.read(
      authServiceProvider,
    );

    Timer.periodic(
      const Duration(
        seconds: AuthConstants.updateLastSeenIntervalSeconds,
      ),
      (
        Timer timer,
      ) async {
        await authService.updateLastSeenStatus();
      },
    );

    state = true;
  }
}