import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/notifications/fcm/fcm_topics_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../settings/providers/settings_service_provider.dart';
import '../providers/auth_service_provider.dart';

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
    final authService = ref.read(
      authServiceProvider,
    );

    final isLoggedIn = authService.isLoggedIn;

    if (!isLoggedIn) {
      ref.router.goNamed(
        AppRouterEnum.login.name,
      );

      return;
    }

    final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
    if (!isConnected) {
      onSuccess();

      return;
    }

    if (isConnected) {
      // No need to await
      FcmTopicsUtils.subscribeTopics(
        topics: await authService.topics,
      );

      ///region Settings

      // Cause after logout all storage will be deleted also with settings
      final settingsService = ref.read(
        settingsServiceProvider,
      );
      await settingsService.prepareGeneral(
        onFailure: (Failure failure) async {},
        onSuccess: () async {},
      );

      //end region Settings

      onSuccess();

      return;
    }
  }
}
