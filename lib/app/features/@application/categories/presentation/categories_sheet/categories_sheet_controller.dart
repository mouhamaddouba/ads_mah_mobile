import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../categories/view_models/category_view_model.dart';
import 'ui/categories_sheet_ui_state.dart';

class CategoriesSheetController extends AutoDisposeNotifier<CategoriesSheetUiState> {
  @override
  CategoriesSheetUiState build() {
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

  CategoriesSheetUiState _onInit() => CategoriesSheetUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required bool forceRefresh,
    required List<CategoryViewModel> viewModels,
    required String? categoryTypeId,
    required String? storeId,
  }) async {
    state = state.copyWith(
      forceRefresh: forceRefresh,
      viewModels: [
        ...viewModels,
      ],
      categoryTypeId: categoryTypeId,
      storeId: storeId,
    );
  }
}

///endregion Events

///region Private functions

///endregion Private functions}
