import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/favorites_toggle_use_case.dart' as toggle_use_case;
import '../providers/favorites_toggle_use_case_provider.dart';

class FavoritesService {
  // To prevent multiple requests for the same item
  static final currentIdsWorkingOn = <String>[];

  final Ref ref;

  FavoritesService({
    required this.ref,
  });

  void toggle({
    required String itemType,
    required String itemId,
    required String? notes,
    required void Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final isWorkingOn = currentIdsWorkingOn.contains(
      itemId,
    );
    if (isWorkingOn) {
      return;
    }

    currentIdsWorkingOn.add(
      itemId,
    );

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    // ref.showLoading();

    final favoritesToggleUseCase = ref.read(
      favoritesToggleUseCaseProvider,
    );

    final result = await favoritesToggleUseCase.call(
      toggle_use_case.Params(
        itemType: itemType,
        itemId: itemId,
        notes: notes,
      ),
    );

    result.fold(
      (Failure failure) async {
        currentIdsWorkingOn.remove(
          itemId,
        );

        // ref.hideLoading();

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<Unit> dataState) async {
        currentIdsWorkingOn.remove(
          itemId,
        );

        // ref.hideLoading();

        onSuccess(
          dataState.message ?? localizations.operationIsDone,
        );
      },
    );
  }
}
