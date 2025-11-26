import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/users/domain/entities/user_info.dart';
import 'package:ads_mah_mobile/app/features/users/providers/users_info_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/favorite_ads/favorite_ads_tab_view_tab_bar_item_enum.dart';
import '../../domain/entities/ad.dart';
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
    await Future.wait(
      [
        _getFavoritedAds(
          onSuccess: onSuccess,
          onFailure: onFailure,
        ),
        _getFollowedUsers(
          onSuccess: onSuccess,
          onFailure: onFailure,
        ),
      ],
    );
  }

  Future<void> _getFavoritedAds({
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
    final currentUserId = (await authService.user)?.id ?? -1;

    final adsService = ref.read(
      adsServiceProvider,
    );

    final allCategories = await adsService.getAllFavorited(
      userId: currentUserId,
    );
    allCategories.fold(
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
        final adCategoryTitleToAdOccurrences = <String, int>{};

        for (final ad in favoritedAds) {
          final title = ad.category?.title;

          if (title == null) {
            continue;
          }

          adCategoryTitleToAdOccurrences.update(
            title,
            (
              int count,
            ) =>
                count + 1,
            ifAbsent: () => 1,
          );
        }

        state = state.copyWith(
          isLoadingFavoritedAds: false,
          favoritedAds: favoritedAds,
          adCategoryTitleToAdOccurrences: adCategoryTitleToAdOccurrences,
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  Future<void> _getFollowedUsers({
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
    final currentUserId = (await authService.user)?.id ?? -1;

    final usersInfoService = ref.read(
      usersInfoServiceProvider,
    );

    final allCategories = await usersInfoService.getAllFollowed(
      followerId: currentUserId,
    );
    allCategories.fold(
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

  void updateSelectedFavoritedAdsCategoryFilter({
    required String categoryTitle,
  }) {
    if (state.selectedFavoritedAdsCategoryFilter == categoryTitle) {
      state = state.copyWith(
        selectedFavoritedAdsCategoryFilter: '',
      );
      return;
    }

    state = state.copyWith(
      selectedFavoritedAdsCategoryFilter: categoryTitle,
    );
  }

  ///endregion Events
}