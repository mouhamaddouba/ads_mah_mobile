import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:ads_mah_mobile/app/graph_ql/users/graph_ql_users_mutations.dart';
import 'package:ads_mah_mobile/app/graph_ql/users/graph_ql_users_queries.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'domain/entities/user_info.dart';
import 'providers/users_info_follow_changes_tracking_provider.dart';

class UsersInfoService {
  final Ref ref;

  const UsersInfoService({
    required this.ref,
  });

  Future<Either<Failure, bool>> updateLastSeenStatus() async {
    late final Either<Failure, bool> eitherResult;

    final authService = ref.read(
      authServiceProvider,
    );
    final userId = (await authService.user)?.id ?? -1;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLUsersMutations.updateLastSeenStatus(),
      variables: {
        'id': userId,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final updateLastSeenStatusResponse = result['updateLastSeenStatus'] as Map<String, dynamic>?;
        final status = updateLastSeenStatusResponse?['status'] as String?;
        final message = updateLastSeenStatusResponse?['message'] as String?;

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

  Future<Either<Failure, UserInfo>> get({
    bool allParameters = false,
    bool allFields = false,

    // Parameters
    bool? idParameter,
    int? idParameterValue,

    // User fields
    bool? userIdField,
    bool? userUsernameField,
    bool? userBioField,
    bool? userProfilePicField,
    bool? userAddressField,
    bool? userIsOnlineField,
    bool? userLastSeenAtField,
    bool? userMemberSinceField,

    // Posted Ads fields
    bool? postedAdIdField,
    bool? postedAdTitleField,
    bool? postedAdPriceField,
    bool? postedAdLocationField,
    bool? postedAdIsFavoritedField,
    bool? postedAdPublishedAtField,
    bool? postedAdFormattedPublishedAtField,

    // Posted ad category fields
    bool? postedAdCategoryIdField,
    bool? postedAdCategoryParentCategoryIdField,
    bool? postedAdCategoryTitleField,

    // Posted ad boosts fields
    bool? postedAdBoostTypeField,

    // Posted ad image fields
    bool? postedAdImageUriField,

    // Followers fields
    bool? followerIdField,

    // Connected devices fields
    bool? deviceIdField,
    bool? deviceSessionTitleField,
    bool? deviceDeviceTypeField,
    bool? deviceAdditionalInfoField,
    bool? deviceIsCurrentField,
  }) async {
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    late final Either<Failure, UserInfo> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.query(
      path: isGuest ? null : AppUrls.authorized,
      customPath: !isGuest ? null : '${AppUrls.serverUrl}/api',
      document: GraphQLUsersQueries.user(
        allParameters: allParameters,
        allFields: allFields,

        // Parameters
        idParameter: idParameter,

        // User fields
        userIdField: userIdField,
        userUsernameField: userUsernameField,
        userBioField: userBioField,
        userProfilePicField: userProfilePicField,
        userAddressField: userAddressField,
        userIsOnlineField: userIsOnlineField,
        userLastSeenAtField: userLastSeenAtField,
        userMemberSinceField: userMemberSinceField,

        // Posted Ads fields
        postedAdIdField: postedAdIdField,
        postedAdTitleField: postedAdTitleField,
        postedAdPriceField: postedAdPriceField,
        postedAdLocationField: postedAdLocationField,
        postedAdIsFavoritedField: postedAdIsFavoritedField,
        postedAdPublishedAtField: postedAdPublishedAtField,
        postedAdFormattedPublishedAtField: postedAdFormattedPublishedAtField,

        // Posted ad category fields
        postedAdCategoryIdField: postedAdCategoryIdField,
        postedAdCategoryParentCategoryIdField: postedAdCategoryParentCategoryIdField,
        postedAdCategoryTitleField: postedAdCategoryTitleField,

        // Posted ad boosts fields
        postedAdBoostTypeField: postedAdBoostTypeField,

        // Posted ad image fields
        postedAdImageUriField: postedAdImageUriField,

        // Followers fields
        followerIdField: followerIdField,

        // Connected devices fields
        deviceIdField: deviceIdField,
        deviceDeviceTypeField: deviceDeviceTypeField,
        deviceSessionTitleField: deviceSessionTitleField,
        deviceAdditionalInfoField: deviceAdditionalInfoField,
        deviceIsCurrentField: deviceIsCurrentField,
      ),
      variables: {
        if (idParameter == true || allParameters) 'id': idParameterValue,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final userResponse = result['user'] as Map<String, dynamic>;

        final userInfo = UserInfo.fromJson(
          userResponse,
        );

        eitherResult = Right(
          userInfo,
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

  Future<Either<Failure, List<UserInfo>>> getAllFollowed({
    required int followerId,
  }) async {
    late final Either<Failure, List<UserInfo>> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.query(
      path: AppUrls.authorized,
      document: GraphQLUsersQueries.followedUsers(
        allFields: true,
      ),
      variables: {
        'followerId': followerId,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final followedUsersResponse = (result['followedUsers'] as List).cast<Map<String, dynamic>>();

        final followedUsers = followedUsersResponse.map(
          (
            Map<String, dynamic> userInfoMap,
          ) {
            final userInfo = UserInfo.fromJson(
              userInfoMap,
            );
            return userInfo;
          },
        ).toList();

        final usersInfoFollowChangesTrackingNotifier = ref.read(
          usersInfoFollowChangesTrackingProvider.notifier,
        );

        usersInfoFollowChangesTrackingNotifier.state = {
          ...usersInfoFollowChangesTrackingNotifier.state,
          for (final followedUser in followedUsers) followedUser.id!: true,
        };

        eitherResult = Right(
          followedUsers,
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

  Future<Either<Failure, bool>> toggleFollow({
    required int userId,
    required int followedUserId,
    required bool currentIsFollowed,
  }) async {
    // ref.updateLastSeenStatus();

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
        final toggleFollowUserResponse = result['toggleFollowUser'] as Map<String, dynamic>?;
        final status = toggleFollowUserResponse?['status'] as String?;
        final message = toggleFollowUserResponse?['message'] as String?;

        if (status == 'success') {
          final usersInfoFollowChangesTrackingNotifier = ref.read(
            usersInfoFollowChangesTrackingProvider.notifier,
          );
          usersInfoFollowChangesTrackingNotifier.state = {
            ...usersInfoFollowChangesTrackingNotifier.state,
            followedUserId: !currentIsFollowed,
          };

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