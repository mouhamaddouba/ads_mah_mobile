import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/description_image_sheet_ui_state.dart';

class DescriptionImageSheetController extends AutoDisposeNotifier<DescriptionImageSheetUiState> {
  @override
  DescriptionImageSheetUiState build() {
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

  DescriptionImageSheetUiState _onInit() => const DescriptionImageSheetUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required String? title,
    required String? brief,
    required String? full,
    required String? imagePath,
  }) {
    state = state.copyWith(
      title: title,
      brief: brief,
      full: full,
      imagePath: imagePath,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
