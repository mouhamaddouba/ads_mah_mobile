import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/users/domain/entities/user_info.dart';
import 'package:ads_mah_mobile/app/features/users/providers/users_info_follow_changes_tracking_provider.dart';
import 'package:ads_mah_mobile/app/features/users/providers/users_info_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/favorite_ads/favorite_ads_tab_view_tab_bar_item_enum.dart';
import '../../domain/entities/ad.dart';
import '../../providers/ads_favorite_changes_tracking_provider.dart';
import '../../providers/ads_service_provider.dart';
import 'ui/favorite_ads_ui_state.dart';

class FavoriteAdsController extends AutoDisposeNotifier<FavoriteAdsUiState> {
  @override
  FavoriteAdsUiState build() {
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

    ref.listen(
      adsFavoriteChangesTrackingProvider,
      (
        Map<int, bool>? previous,
        Map<int, bool>? next,
      ) async {
        await handleAdsFavoriteChange(
          previous: previous,
          next: next,
        );
      },
    );

    ref.listen(
      usersInfoFollowChangesTrackingProvider,
      (
        Map<int, bool>? previous,
        Map<int, bool>? next,
      ) async {
        await handleUsersFollowChange(
          previous: previous,
          next: next,
        );
      },
    );

    return state;
  }

  ///region Lifecycle

  FavoriteAdsUiState _onInit() => FavoriteAdsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    // ref.updateLastSeenStatus();

    await Future.wait(
      [
        _getCurrentUser(
          onSuccess: onSuccess,
          onFailure: onFailure,
        ),
        getFavoritedAds(
          onSuccess: onSuccess,
          onFailure: onFailure,
        ),
        getFollowedUsers(
          onSuccess: onSuccess,
          onFailure: onFailure,
        ),
      ],
    );
  }

  Future<void> _getCurrentUser({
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
    final user = await authService.user;

    if (user == null) {
      state = state.copyWith(
        isLoadingCurrentUser: false,
      );

      await onFailure(
        'Error fetching user',
        DialogTypeEnum.error,
      );

      return;
    }

    state = state.copyWith(
      isLoadingCurrentUser: false,
      currentUser: user,
    );
    await onSuccess(
      '',
    );
  }

  Future<void> getFavoritedAds({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.isLoadingFavoritedAds) {
      return;
    }
    state = state.copyWith(
      isLoadingFavoritedAds: true,
    );

    final authService = ref.read(
      authServiceProvider,
    );
    final currentUserId = (await authService.user)?.id ?? -1;

    final adsService = ref.read(
      adsServiceProvider,
    );

    final favoritedAds = await adsService.getAllFavorited(
      userId: currentUserId,
    );
    favoritedAds.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingFavoritedAds: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        List<Ad> favoritedAds,
      ) async {
        state = state.copyWith(
          isLoadingFavoritedAds: false,
          favoritedAds: favoritedAds,
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  void updateIsLoadingFavoritedAds({
    required bool isLoadingFavoritedAds,
  }) {
    if (state.isLoadingFavoritedAds == isLoadingFavoritedAds) {
      return;
    }

    state = state.copyWith(
      isLoadingFavoritedAds: isLoadingFavoritedAds,
    );
  }

  Future<void> getFollowedUsers({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.isLoadingFollowedUsers) {
      return;
    }
    state = state.copyWith(
      isLoadingFollowedUsers: true,
    );

    final authService = ref.read(
      authServiceProvider,
    );
    final currentUserId = (await authService.user)?.id ?? -1;

    final usersInfoService = ref.read(
      usersInfoServiceProvider,
    );

    final result = await usersInfoService.getAllFollowed(
      followerId: currentUserId,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingFollowedUsers: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        List<UserInfo> followedUsers,
      ) async {
        state = state.copyWith(
          isLoadingFollowedUsers: false,
          followedUsers: followedUsers,
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  Future<void> handleAdsFavoriteChange({
    Map<int, bool>? previous,
    Map<int, bool>? next,
  }) async {
    // AppPrintUtils.appPrint(previous);
    // AppPrintUtils.appPrint(next);

    if (previous == next) {
      return;
    }
    if (next == null || previous == null) {
      return;
    }

    final withoutDuplicates = {
      ...next,
    }..removeWhere(
        (
          int adId,
          bool isFavorited,
        ) {
          final isNotChanged = previous[adId] == isFavorited;

          return isNotChanged;
        },
      );

    // AppPrintUtils.appPrint('without duplicates $withoutDuplicates');

    // Nothing changed
    if (withoutDuplicates.isEmpty) {
      return;
    }

    // final addedIds = withoutDuplicates.entries.where(
    //   (
    //     MapEntry<int, bool> entry,
    //   ) {
    //     final isAdded = entry.value == true;
    //
    //     return isAdded;
    //   },
    // ).map(
    //   (
    //     MapEntry<int, bool> entry,
    //   ) {
    //     return entry.key;
    //   },
    // ).toList();
    //
    // final removedIds = withoutDuplicates.entries.where(
    //   (
    //     MapEntry<int, bool> entry,
    //   ) {
    //     final isRemoved = entry.value == false;
    //
    //     return isRemoved;
    //   },
    // ).map(
    //   (
    //     MapEntry<int, bool> entry,
    //   ) {
    //     return entry.key;
    //   },
    // ).toList();

    // AppPrintUtils.appPrint('added ids $addedIds');
    // AppPrintUtils.appPrint('removed ids $removedIds');

    await getFavoritedAds(
      onSuccess: (message) async {},
      onFailure: (message, dialogTypeEnum) async {},
    );

    // if (removedIds.isNotEmpty) {
    //   removeFavoritedAds(
    //     adIds: removedIds,
    //   );
    //   AppPrintUtils.appPrint('removed');
    // }
    //
    // if (addedIds.isNotEmpty) {
    //   await getFavoritedAds(
    //     onSuccess: (message) async {},
    //     onFailure: (message, dialogTypeEnum) async {},
    //   );
    //   AppPrintUtils.appPrint('added');
    // }
  }

  Future<void> handleUsersFollowChange({
    Map<int, bool>? previous,
    Map<int, bool>? next,
  }) async {
    // AppPrintUtils.appPrint(previous);
    // AppPrintUtils.appPrint(next);

    if (previous == next) {
      return;
    }
    if (next == null || previous == null) {
      return;
    }

    final withoutDuplicates = {
      ...next,
    }..removeWhere(
        (
          int userId,
          bool isFollowed,
        ) {
          final isNotChanged = previous[userId] == isFollowed;

          return isNotChanged;
        },
      );

    // AppPrintUtils.appPrint('without duplicates $withoutDuplicates');

    // Nothing changed
    if (withoutDuplicates.isEmpty) {
      return;
    }

    final addedIds = withoutDuplicates.entries.where(
      (
        MapEntry<int, bool> entry,
      ) {
        final isAdded = entry.value == true;

        return isAdded;
      },
    ).map(
      (
        MapEntry<int, bool> entry,
      ) {
        return entry.key;
      },
    ).toList();

    final removedIds = withoutDuplicates.entries.where(
      (
        MapEntry<int, bool> entry,
      ) {
        final isRemoved = entry.value == false;

        return isRemoved;
      },
    ).map(
      (
        MapEntry<int, bool> entry,
      ) {
        return entry.key;
      },
    ).toList();

    // AppPrintUtils.appPrint('added ids $addedIds');
    // AppPrintUtils.appPrint('removed ids $removedIds');

    await getFollowedUsers(
      onSuccess: (message) async {},
      onFailure: (message, dialogTypeEnum) async {},
    );

    // if (removedIds.isNotEmpty) {
    //   removeFollowedUsers(
    //     adIds: removedIds,
    //   );
    //   AppPrintUtils.appPrint('removed');
    // }
    //
    // if (addedIds.isNotEmpty) {
    //   await getFollowedUsers(
    //     onSuccess: (message) async {},
    //     onFailure: (message, dialogTypeEnum) async {},
    //   );
    //   AppPrintUtils.appPrint('added');
    // }
  }

  void updateTabViewSelectedTab({
    required String selectedTabKey,
  }) {
    final selectedTab = FavoriteAdsTabViewTabBarItemEnum.values.firstWhere(
      (
        FavoriteAdsTabViewTabBarItemEnum element,
      ) =>
          element.key == selectedTabKey,
    );

    if (state.tabViewSelectedTab == selectedTab) {
      return;
    }

    state = state.copyWith(
      tabViewSelectedTab: selectedTab,
    );
  }

  void removeFavoritedAds({
    required List<int> adIds,
  }) {
    state = state.copyWith(
      favoritedAds: [
        ...state.favoritedAds,
      ]..removeWhere(
          (
            Ad ad,
          ) {
            return adIds.contains(
              ad.id,
            );
          },
        ),
    );
  }

  void removeFollowedUsers({
    required List<int> userIds,
  }) {
    state = state.copyWith(
      followedUsers: [
        ...state.followedUsers
          ..removeWhere(
            (
              UserInfo user,
            ) {
              return userIds.contains(
                user.id,
              );
            },
          ),
      ],
    );
  }

  ///endregion Events
}