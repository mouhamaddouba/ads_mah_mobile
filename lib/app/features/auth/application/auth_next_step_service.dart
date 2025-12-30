import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';
import 'package:ads_mah_mobile/app/features/settings/providers/settings_service_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AuthNextStepService {
  final Ref ref;

  AuthNextStepService({
    required this.ref,
  });

  Future<void> process({
    required Future<void> Function() onSuccess,
    required Future<void> Function(
      Failure failure,
    ) onFailure,
  }) async {
    final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
    if (!isConnected) {
      onSuccess();

      return;
    }

    if (isConnected) {
      ///region Settings

      // Cause after logout all storage will be deleted also with settings
      final settingsService = ref.read(
        settingsServiceProvider,
      );
      final aboutApp = await settingsService.aboutAppFromRemote;

      // await settingsService.prepareGeneral(
      //   onFailure: (Failure failure) async {},
      //   onSuccess: () async {},
      // );

      ///endregion Settings

      // final authService = ref.read(
      //   authServiceProvider,
      // );
      //
      // final isLoggedIn = authService.isLoggedIn;
      //
      // if (isLoggedIn) {}

      onSuccess();

      return;
    }
  }
}