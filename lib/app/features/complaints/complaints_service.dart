import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/graph_ql/complaints/graph_ql_complaints_mutations.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ComplaintsService {
  final Ref ref;

  const ComplaintsService({
    required this.ref,
  });

  Future<Either<Failure, bool>> submitComplaint({
    required bool isAdComplaint,
    required int userId,
    required int reasonId,
    required String text,
    int? adId,
  }) async {
    late final Either<Failure, bool> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLComplaintsMutations.complaint(
        isAdComplaint: isAdComplaint,
      ),
      variables: {
        'complainantId': userId,
        'reasonId': reasonId,
        'text': text,
        if (isAdComplaint) 'adId': adId,
      },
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