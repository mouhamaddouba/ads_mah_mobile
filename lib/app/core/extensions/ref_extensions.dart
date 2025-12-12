import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/users/providers/users_info_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_blocking_loading_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../routing/app_router_provider.dart';

extension RefExtensions on Ref {
  void showLoading({
    String? title,
    String? description,
  }) {
    read(
      appBlockingLoadingStateProvider.notifier,
    ).state = AppBlockingLoadingState(
      isLoading: true,
      title: title,
      description: description,
    );
  }

  void hideLoading() {
    read(
      appBlockingLoadingStateProvider.notifier,
    ).state = AppBlockingLoadingState(
      isLoading: false,
    );
  }

  GoRouter get router => read(
        goRouterProvider,
      );

  Future<void> updateLastSeenStatus({
    Future<void> Function(
      Map<String, dynamic> startData,
    )? onStart,
    Future<void> Function(
      Map<String, dynamic> successData,
    )? onSuccess,
    Future<void> Function(
      Map<String, dynamic> failureData,
    )? onFailure,
  }) async {
    final authService = read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;
    if (isGuest) {
      return;
    }

    await onStart?.call(
      {},
    );

    final usersInfoService = read(
      usersInfoServiceProvider,
    );

    final result = await usersInfoService.updateLastSeenStatus();
    result.fold(
      (
        Failure failure,
      ) async {
        await onFailure?.call(
          {
            'message': failure.message,
            'dialogType': DialogTypeEnum.error,
          },
        );
      },
      (
        bool isSuccess,
      ) async {
        await onSuccess?.call(
          {
            'isSuccess': isSuccess,
          },
        );
      },
    );
  }
}