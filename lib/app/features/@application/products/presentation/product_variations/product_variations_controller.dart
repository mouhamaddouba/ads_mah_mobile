import 'dart:async';

import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/product_variations_ui_state.dart';
import 'view_models/product_variations_Item_view_model.dart';

class ProductVariationsController extends AutoDisposeNotifier<ProductVariationsUiState> {
  @override
  ProductVariationsUiState build() {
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

  ProductVariationsUiState _onInit() => ProductVariationsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required String productId,
    required String? storeId,
    required List<ProductVariationsItemViewModel> viewModels,
  }) async {
    state = state.copyWith(
      isLoading: false,
      productId: productId,
      storeId: storeId,
      viewModels: viewModels,
    );
  }

  Future<void> select({
    required int index,
    required ProductVariationsItemViewModel viewModel,
  }) async {
    final viewModels = state.viewModels;

    var currentViewModel = viewModels[index];

    final indexOfOldSelectedItem = viewModels.indexWhere(
      (element) => element.isSelected,
    );

    if (indexOfOldSelectedItem != -1) {
      viewModels[indexOfOldSelectedItem] = viewModels[indexOfOldSelectedItem].copyWith(
        isSelected: false,
      );
    }

    viewModels[index] = currentViewModel.copyWith(
      isSelected: true,
    );

    state = state.copyWith(
      viewModels: [
        ...viewModels,
      ],
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions}
}
