import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';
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
    // final authService = ref.read(
    //   authServiceProvider,
    // );

    // final isLoggedIn = authService.isLoggedIn;
    // final isGuest = authService.isGuest;

    // if (!isLoggedIn) {
    //   ref.router.goNamed(
    //     AppRouterEnum.login.name,
    //   );
    //
    //   return;
    // }

    final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
    if (!isConnected) {
      onSuccess();

      return;
    }

    if (isConnected) {
      ///region Settings

      // Cause after logout all storage will be deleted also with settings
      // final settingsService = ref.read(
      //   settingsServiceProvider,
      // );
      // await settingsService.prepareGeneral(
      //   onFailure: (Failure failure) async {},
      //   onSuccess: () async {},
      // );

      ///endregion Settings

      onSuccess();

      return;
    }
  }
}