import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:ads_mah_mobile/app/graph_ql/users/graph_ql_users_mutations.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class UsersInfoService {
  final Ref ref;

  const UsersInfoService({
    required this.ref,
  });

  Future<Either<Failure, bool>> toggleFollow({
    required int userId,
    required int followedUserId,
  }) async {
    late final Either<Failure, bool> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLUsersMutations.toggleFollowUser(),
      variables: {
        'followerId': userId,
        'followeeId': followedUserId,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final toggleAdAsFavoriteResponse = result['toggleFollowUser'] as Map<String, dynamic>?;
        final status = toggleAdAsFavoriteResponse?['status'] as String?;
        final message = toggleAdAsFavoriteResponse?['message'] as String?;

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