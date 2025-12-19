import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/providers/categories_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/user_info_details_ratings_filter_enum.dart';
import '../../domain/entities/user_info.dart';
import '../../providers/users_info_service_provider.dart';
import 'ui/user_info_details_ui_state.dart';

class UserInfoDetailsController extends AutoDisposeNotifier<UserInfoDetailsUiState> {
  @override
  UserInfoDetailsUiState build() {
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

  UserInfoDetailsUiState _onInit() => UserInfoDetailsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required int userId,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    // ref.updateLastSeenStatus();

    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    await Future.wait(
      [
        if (!isGuest)
          _getCurrentUser(
            onSuccess: onSuccess,
            onFailure: onFailure,
          ),
        // _getAllCategories(
        //   onSuccess: onSuccess,
        //   onFailure: onFailure,
        // ),
        _getUser(
          id: userId,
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
        isFailedLoadingCurrentUser: true,
      );

      await onFailure(
        'Error fetching current user',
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

  Future<void> _getUser({
    required int id,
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
    final allCategories = await usersInfoService.get(
      idParameter: true,
      idParameterValue: id,
      allFields: true,
      deviceIdField: false,
      deviceAdditionalInfoField: false,
      deviceIsCurrentField: false,
      deviceSessionTitleField: false,
    );
    allCategories.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingUser: false,
          isFailedLoadingUser: true,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        UserInfo user,
      ) async {
        state = state.copyWith(
          isLoadingUser: false,
          user: user,
        );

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
    final allCategories = await categoriesService.getAll(
      allFields: true,
      categoryImageUrlField: false,
      descendantCategoryImageUrlField: false,
      descendantCategoryParentCategoryIdField: false,
      categorySpecAdTypesField: false,
      // Might be needed
      categorySpecIsRequiredField: false, // Might be needed
    );
    allCategories.fold(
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
        // final categoryIdToCategory = _mapCategoryIdToCategory(
        //   categories,
        // );
        //
        // final categorySpecIdToCategorySpec = _mapCategorySpecIdToCategorySpec();
        //
        // final categoryIdToSiblingsIds = _mapCategoryIdToSiblingsIds(
        //   categories,
        // );

        state = state.copyWith(
          isLoadingCategories: false,
          categories: categories,
          // categoryIdToCategory: categoryIdToCategory,
          // categorySpecIdToCategorySpec: categorySpecIdToCategorySpec,
          // categoryIdToSiblingsIds: categoryIdToSiblingsIds,
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  void updateTabViewSelectedTab({
    required String key,
  }) {
    if (state.tabViewSelectedTabKey == key) {
      return;
    }

    state = state.copyWith(
      tabViewSelectedTabKey: key,
    );
  }

  void updateSelectedRatingFilter({
    required UserInfoDetailsRatingsFilterEnum filter,
  }) {
    if (state.selectedRatingFilter == filter) {
      return;
    }

    state = state.copyWith(
      selectedRatingFilter: filter,
    );
  }

  ///endregion Events
}