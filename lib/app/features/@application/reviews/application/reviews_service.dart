import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../domain/entities/review.dart';
import '../domain/use_cases/reviews_upsert_use_case.dart' as reviews_upsert_use_case;
import '../providers/reviews_upsert_use_case_provider.dart';

class ReviewsService {
  final Ref ref;

  ReviewsService({
    required this.ref,
  });

  Future<void> upsert({
    required String? id,
    required String type,
    required double rating,
    required String? comment,
    required String orderId,
    required String? storeId,
    required String? productId,
    required String? productVariationId,
    required String? deliveryUserId,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required void Function(
      String message,
    ) onSuccess,
  }) async {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    ref.showLoading(
      title: localizations.pleaseWait,
    );

    final reviewsUpsertUseCase = ref.read(
      reviewsUpsertUseCaseProvider,
    );

    final result = await reviewsUpsertUseCase.call(
      reviews_upsert_use_case.Params(
        id: id,
        type: type,
        rating: rating,
        comment: comment,
        orderId: orderId,
        storeId: storeId,
        productId: productId,
        productVariationId: productVariationId,
        deliveryUserId: deliveryUserId,
      ),
    );

    await result.fold(
      (
        Failure failure,
      ) async {
        ref.hideLoading();

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<Unit> dataState) async {
        ref.hideLoading();

        onSuccess(
          dataState.message.isNullOrEmpty ? localizations.operationIsDone : dataState.message!,
        );
      },
    );
  }
}
