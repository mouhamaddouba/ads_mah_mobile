import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/constants/enums/favorite_types_enum.dart';
import '../../domain/entities/favorite.dart' as domain;
import '../../domain/use_cases/favorites_get_all_use_case.dart';
import '../../providers/favorites_get_all_use_case_provider.dart';
import 'ui/favorites_ui_state.dart';
import 'view_models/favorite_types_view_model.dart';
import 'view_models/favorite_view_model.dart';

class FavoritesController extends AutoDisposeNotifier<FavoritesUiState> {
  @override
  FavoritesUiState build() {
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

  FavoritesUiState _onInit() => FavoritesUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = await authService.isGuest;

    if (!isGuest) {
      prepareFavoriteTypesViewModels(
        favoriteTypes: FavoriteTypesEnum.product.key,
        onFailure: onFailure,
      );
    }

    state = state.copyWith(
      isGuest: isGuest,
    );
  }

  void refresh({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      isPaging: false,
      viewModels: FavoriteViewModel.defaultObj().mockData,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void getAll({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final favoritesGetAllUseCase = ref.read(
      favoritesGetAllUseCaseProvider,
    );

    state = state.copyWith(
      isLoading: !state.isPaging,
    );

    final result = await favoritesGetAllUseCase.call(
      Params(
        pageSize: state.paging.pageSize,
        pageNumber: state.paging.pageNumber,
        withPaging: state.paging.withPaging,
        // itemType: FavoriteTypesEnum.product.key,
        itemType: state.favoriteType,
      ),
    );

    result.fold(
      (Failure failure) async {
        state = state.copyWith(
          isLoading: false,
          isPaging: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<List<domain.Favorite>> dataState) async {
        if (dataState.failure != null) {
          await onFailure(
            dataState.failure?.message ?? '',
            DialogTypeEnum.warning,
          );
        }

        if (dataState is DoneState) {
          List<FavoriteViewModel> newDataList = [];

          if (state.paging.nextPage != -1) {
            newDataList = state.viewModels;
          }

          final newViewModels = <FavoriteViewModel>[];

          dataState.data.map(
            (element) {
              newViewModels.add(
                FavoriteViewModel(
                  data: element,
                ),
              );
            },
          ).toList();

          newDataList.addAll(
            newViewModels,
          );

          state = state.copyWith(
            viewModels: newDataList,
            paging: dataState.paging,
            isLoading: false,
            isPaging: false,
          );
        }
      },
    );
  }

  void prepareFavoriteTypesViewModels({
    required String favoriteTypes,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    final favoriteTypesViewModels = FavoriteTypesEnum.filter
        .map(
          (element) => FavoriteTypesViewModel(
            data: element,
            isSelected: element.key == favoriteTypes,
          ),
        )
        .toList();

    state = state.copyWith(
      favoriteTypesViewModels: [
        ...favoriteTypesViewModels,
      ],
      favoriteType: favoriteTypes,
    );
    if (favoriteTypesViewModels.isNotEmpty) {
      getAll(
        onFailure: onFailure,
      );
    }
  }

  void getPage({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    if (state.isPaging || state.paging.nextPage == -1 || state.isLoading) {
      return;
    }

    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: state.paging.nextPage,
      ),
      isPaging: true,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  Future<void> selectFavoriteTypes({
    required int favoriteTypesIndex,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final favoriteTypesViewModels = [
      ...state.favoriteTypesViewModels,
    ];

    var favoriteTypesViewModel = favoriteTypesViewModels[favoriteTypesIndex];

    final indexOfOldSelectedItem = favoriteTypesViewModels.indexWhere(
      (element) => element.isSelected,
    );

    if (indexOfOldSelectedItem != -1) {
      favoriteTypesViewModels[indexOfOldSelectedItem] = favoriteTypesViewModels[indexOfOldSelectedItem].copyWith(
        isSelected: false,
      );
    }

    favoriteTypesViewModel = favoriteTypesViewModel.copyWith(
      isSelected: true,
    );

    favoriteTypesViewModels[favoriteTypesIndex] = favoriteTypesViewModel;

    state = state.copyWith(
      favoriteTypesViewModels: [
        ...favoriteTypesViewModels,
      ],
      favoriteType: favoriteTypesViewModel.data.key,
    );

    refresh(
      onFailure: onFailure,
    );
  }

  void updateState({
    required FavoritesUiState newState,
  }) {
    state = newState;
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions}
}
