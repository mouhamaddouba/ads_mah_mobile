import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/providers/categories_service_provider.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/routing/dashboard_routing.dart';
import 'package:ads_mah_mobile/app/features/users/providers/users_info_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/enum/dashboard_options_type_enum.dart';
import '../core/enum/dashboard_page_enum.dart';
import 'ui/dashboard_ui_state.dart';

class DashboardController extends Notifier<DashboardUiState> {
  @override
  DashboardUiState build() {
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

  DashboardUiState _onInit() => DashboardUiState.defaultObj();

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
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    await Future.wait(
      [
        _updateLastSeenStatus(
          onSuccess: onSuccess,
          onFailure: onFailure,
        ),
        if (!isGuest)
          _getCurrentUser(
            onSuccess: onSuccess,
            onFailure: onFailure,
          ),
        _getAllCategories(
          onSuccess: onSuccess,
          onFailure: onFailure,
        ),
      ],
    );
  }

  void toPublishAd() {
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    if (isGuest) {
      ref.dashboardToLogin();

      return;
    }

    ref.dashboardToPublishAd();
  }

  void toFavoriteAds() {
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    if (isGuest) {
      ref.dashboardToLogin();

      return;
    }

    ref.dashboardToFavoriteAds();
  }

  void toNotifications() {
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    if (isGuest) {
      ref.dashboardToLogin();

      return;
    }

    ref.dashboardToNotifications();
  }

  void toLogin() {
    ref.dashboardToLogin();
  }

  void toProfile() {
    ref.dashboardToProfile();
  }

  void toAdsSearch({
    int? categoryId,
    int? selectableCategorySpecId,
    int? selectableCategorySpecSelectedValueId,
  }) {
    //TODO: Currently testing if tracking will update automatically without pop scope thing
    ref.dashboardToAdsSearch(
      categoryId: categoryId,
      selectableCategorySpecId: selectableCategorySpecId,
      selectableCategorySpecSelectedValueId: selectableCategorySpecSelectedValueId,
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
      await onFailure(
        '',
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

  Future<void> _updateLastSeenStatus({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final usersInfoService = ref.read(
      usersInfoServiceProvider,
    );
    final result = await usersInfoService.updateLastSeenStatus();
    result.fold(
      (
        Failure failure,
      ) async {
        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        bool isSuccess,
      ) async {
        await onSuccess(
          '',
        );
      },
    );
  }

  Future<void> _getAllCategories({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final categoriesService = ref.read(
      categoriesServiceProvider,
    );
    final result = await categoriesService.getAll(
      allFields: true,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingCategories: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        List<Category> categories,
      ) async {
        state = state.copyWith(
          isLoadingCategories: false,
          categories: categories,
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  void updateCurrentOptions({
    required DashboardOptionsTypeEnum currentOptions,
  }) {
    if (state.currentOptions == currentOptions) {
      return;
    }

    state = state.copyWith(
      currentOptions: currentOptions,
    );
  }

  void updateSelectedCategory({
    required Category? category,
  }) {
    state = state.copyWith(
      selectedCategory: category,
    );
  }

  void isFullScreenEnabledDrawer() {
    state = state.copyWith(
      isDrawerExpanded: !state.isDrawerExpanded,
    );
  }

  void updateSelectedPageKey({
    required String value,
  }) {
    state = state.copyWith(
      selectedPageKey: value,
    );
  }

  void toFirsPage() {
    final isClient = true;

    final pageKey = isClient ? DashboardPageEnum.home.key : DashboardPageEnum.home.key;
    updateSelectedPageKey(
      value: pageKey,
    );
  }

// TODO: Try to use this in provider to close drawer after going to a page
// void closeDrawer({
//   required BuildContext context,
// }) {
//   Scaffold.of(
//     context,
//   ).closeDrawer();
// }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}