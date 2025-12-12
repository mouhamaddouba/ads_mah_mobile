import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'core/values/enums/complaint_target_type_enum.dart';
import 'domain/entities/complaint_reason.dart';

class ComplaintsService {
  final Ref ref;

  const ComplaintsService({
    required this.ref,
  });

  Future<Either<Failure, List<ComplaintReason>>> getAllComplaintReasons({
    int? parentReasonIdValue,
    required ComplaintTargetTypeEnum targetValue,
  }) async {
    late final Either<Failure, List<ComplaintReason>> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.query(
      path: AppUrls.authorized,
      document: '''
        query complaintReasons {
          complaintReasons(
              parentReasonId: $parentReasonIdValue
              type: "${targetValue.key}"
          ) {
              id
              parentReasonId
              title
              descendantReasons {
                  id
                  parentReasonId
                  title
                  description
              }
          }
      }
      ''',
      // NO VARIABLES
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final complaintReasonsResponse =
            (result['complaintReasons'] as List).cast<Map<String, dynamic>>();

        eitherResult = Right(
          complaintReasonsResponse.map(
            (
              Map<String, dynamic> complaintReasonMap,
            ) {
              final complaintReason = ComplaintReason.fromJson(
                complaintReasonMap,
              );
              return complaintReason;
            },
          ).toList(),
        );
      },
      onFailure: (
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }

  Future<Either<Failure, bool>> submitComplaint({
    required ComplaintTargetTypeEnum targetValue,
    required int userIdValue,
    int? adIdValue,
    int? complaintAboutUserIdValue,
    required int reasonIdValue,
    required String textValue,
  }) async {
    ref.updateLastSeenStatus();

    late final Either<Failure, bool> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.mutation(
      path: AppUrls.authorized,
      document: '''
      mutation complaint {
        complaint(
            complainantId: $userIdValue
            targetType: "${targetValue.key}"
            ${adIdValue == null ? '' : 'adId: $adIdValue'}
            ${complaintAboutUserIdValue == null ? '' : 'userId: $complaintAboutUserIdValue'}
            reasonId: $reasonIdValue
            text: "$textValue"
        ) {
            status
            message
        }
      }
      ''',
      // NO VARIABLES
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final complaintResponse = result['complaint'] as Map<String, dynamic>?;
        final status = complaintResponse?['status'] as String?;
        final message = complaintResponse?['message'] as String?;

        if (status == 'success') {
          eitherResult = Right(
            true,
          );
        }
        if (status != 'success') {
          eitherResult = Right(
            false,
          );
        }
      },
      onFailure: (
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }
}