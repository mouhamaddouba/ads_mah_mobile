import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';

import '../../domain/entities/review.dart';
import '../../domain/use_cases/reviews_upsert_use_case.dart' as reviews_upsert_use_case;
import '../../providers/reviews_upsert_use_case_provider.dart';
import 'ui/review_sheet_ui_state.dart';

class ReviewSheetController extends AutoDisposeNotifier<ReviewSheetUiState> {
  @override
  ReviewSheetUiState build() {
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

  ReviewSheetUiState _onInit() => ReviewSheetUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events
  void afterViewReady({
    required String type,
    required String orderId,
    required String? storeId,
    required String? productId,
    required String? productVariationId,
    required String? deliveryUserId,
    required String? name,
    required Media? image,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      type: type,
      orderId: orderId,
      storeId: storeId,
      productId: productId,
      productVariationId: productVariationId,
      deliveryUserId: deliveryUserId,
      name: name,
      image: image,
    );
  }

  void updateState({
    required ReviewSheetUiState newState,
  }) {
    state = newState;
  }

  void updateRating({
    required double value,
  }) {
    if (value == state.rating) {
      return;
    }

    state = state.copyWith(
      rating: value,
    );
  }

  void updateComment({
    required String value,
  }) {
    if (value == state.comment) {
      return;
    }

    state = state.copyWith(
      comment: value,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
