import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/my_ads/routing/my_ads_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/my_ads/my_ads_tab_view_tab_bar_item_enum.dart';
import '../../domain/entities/ad.dart';
import '../../providers/ads_service_provider.dart';
import 'ui/my_ads_ui_state.dart';

class MyAdsController extends AutoDisposeNotifier<MyAdsUiState> {
  @override
  MyAdsUiState build() {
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

  MyAdsUiState _onInit() => MyAdsUiState.defaultObj();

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
        // _getCurrentUser(
        //   onSuccess: onSuccess,
        //   onFailure: onFailure,
        // ),
        getAds(
          onSuccess: onSuccess,
          onFailure: onFailure,
        ),
      ],
    );
  }

  Future<void> toPublishAd() async {
    await ref.myAdsToPublishAd();

    await getAds(
      onSuccess: (
        String message,
      ) async {},
      onFailure: (
        String message,
        DialogTypeEnum dialogTypeEnum,
      ) async {},
    );
  }

  // Future<void> _getCurrentUser({
  //   required Future<void> Function(
  //     String message,
  //   ) onSuccess,
  //   required Future<void> Function(
  //     String message,
  //     DialogTypeEnum dialogTypeEnum,
  //   ) onFailure,
  // }) async {
  //   final authService = ref.read(
  //     authServiceProvider,
  //   );
  //   final user = await authService.user;
  //
  //   if (user == null) {
  //     await onFailure(
  //       '',
  //       DialogTypeEnum.error,
  //     );
  //
  //     return;
  //   }
  //
  //   state = state.copyWith(
  //     isLoadingCurrentUser: false,
  //     currentUser: user,
  //   );
  //   await onSuccess(
  //     '',
  //   );
  // }

  Future<void> getAds({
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

    final ads = await adsService.getAll(
      userIdParameterValue: currentUserId,
    );
    ads.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingAds: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        List<Ad> ads,
      ) async {
        state = state.copyWith(
          isLoadingAds: false,
          ads: ads,
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  void updateIsLoadingAds({
    required bool isLoadingAds,
  }) {
    if (state.isLoadingAds == isLoadingAds) {
      return;
    }

    state = state.copyWith(
      isLoadingAds: isLoadingAds,
    );
  }

  void updateTabViewSelectedTab({
    required String selectedTabKey,
  }) {
    final selectedTab = MyAdsTabViewTabBarItemEnum.values.firstWhere(
      (
        MyAdsTabViewTabBarItemEnum element,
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

// void removeFavoritedAds({
//   required List<Ad> ads,
// }) {
//   final removedIds = ads
//       .map(
//         (
//           Ad ad,
//         ) =>
//             ad.id ?? -2,
//       )
//       .toList();
//
//   state = state.copyWith(
//     favoritedAds: [
//       ...state.favoritedAds
//         ..removeWhere(
//           (
//             Ad ad,
//           ) {
//             return removedIds.contains(
//               ad.id,
//             );
//           },
//         ),
//     ],
//   );
// }

  ///endregion Events
}
