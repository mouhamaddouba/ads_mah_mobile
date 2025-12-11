import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/ads/providers/ads_favorite_changes_tracking_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/routing/users_info_routing.dart';
import 'package:ads_mah_mobile/app/features/users/providers/users_info_follow_changes_tracking_provider.dart';
import 'package:ads_mah_mobile/app/features/users/providers/users_info_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/users_info_ui_state.dart';

class UsersInfoController extends AutoDisposeNotifier<UsersInfoUiState> {
  @override
  UsersInfoUiState build() {
    ///region Lifecycle

    final state = _onInit();

    ref.onResume(
      () {
        _onResume();
      },
    );

    ref.onCancel(
      () {
        _onCancel();
      },
    );

    ref.onDispose(
      () {
        _onDispose();
      },
    );

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle

  UsersInfoUiState _onInit() => UsersInfoUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required int id,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {}

  void toUserDetails({
    required int userId,
  }) async {
    final result = await ref.usersInfoToUserDetails(
      userId: userId,
    );

    final adsFavoriteChangesTrackingNotifier = ref.read(
      adsFavoriteChangesTrackingProvider.notifier,
    );

    if (result != null) {
      adsFavoriteChangesTrackingNotifier.state = {
        ...result,
      };
    }
  }

  Future<void> showComplaint({
    required Future<void> Function() onStart,
  }) async {
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    if (isGuest) {
      ref.usersInfoToLogin();

      return;
    }

    await onStart();
  }

  Future<void> toggleFollow({
    required int followedUserId,
    required bool currentIsFollowed,
    Future<void> Function()? onStart,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    if (isGuest) {
      ref.usersInfoToLogin();

      return;
    }

    if (state.currentFollowedUserIdsBeingFollowToggled.contains(
      followedUserId,
    )) {
      return;
    }

    await onStart?.call();

    state = state.copyWith(
      currentFollowedUserIdsBeingFollowToggled: state.currentFollowedUserIdsBeingFollowToggled
        ..add(
          followedUserId,
        ),
    );

    final authUser = await authService.user;
    final userId = authUser?.id ?? -1;

    final usersInfoService = ref.read(
      usersInfoServiceProvider,
    );
    final result = await usersInfoService.toggleFollow(
      userId: userId,
      followedUserId: followedUserId,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          currentFollowedUserIdsBeingFollowToggled: state.currentFollowedUserIdsBeingFollowToggled
            ..remove(
              followedUserId,
            ),
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        bool isSuccess,
      ) async {
        if (isSuccess) {
          final usersInfoFollowChangesTrackingNotifier = ref.read(
            usersInfoFollowChangesTrackingProvider.notifier,
          );
          usersInfoFollowChangesTrackingNotifier.state = {
            ...usersInfoFollowChangesTrackingNotifier.state,
            followedUserId: !currentIsFollowed,
          };

          state = state.copyWith(
            currentFollowedUserIdsBeingFollowToggled: state.currentFollowedUserIdsBeingFollowToggled
              ..remove(
                followedUserId,
              ),
          );

          await onSuccess(
            '',
          );
        }
        if (!isSuccess) {
          state = state.copyWith(
            currentFollowedUserIdsBeingFollowToggled: state.currentFollowedUserIdsBeingFollowToggled
              ..remove(
                followedUserId,
              ),
          );

          await onFailure(
            'Error toggling user follow',
            DialogTypeEnum.error,
          );
        }
      },
    );
  }

  ///endregion Events
}