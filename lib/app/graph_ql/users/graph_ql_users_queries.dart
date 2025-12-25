import '../graph_ql_field.dart';
import 'fields/graph_ql_followed_user_others_review_field.dart';
import 'fields/graph_ql_followed_user_others_review_user_field.dart';
import 'fields/graph_ql_user_connected_device_field.dart';
import 'fields/graph_ql_user_field.dart';
import 'fields/graph_ql_user_follower_field.dart';
import 'fields/graph_ql_user_others_review_field.dart';
import 'fields/graph_ql_user_others_review_user_field.dart';
import 'fields/graph_ql_user_posted_ad_boost_field.dart';
import 'fields/graph_ql_user_posted_ad_category_field.dart';
import 'fields/graph_ql_user_posted_ad_field.dart';
import 'fields/graph_ql_user_posted_ad_image_field.dart';
import 'fields/graph_ql_user_posted_ad_user_field.dart';

class GraphQLUsersQueries {
  static String user({
    bool allParameters = false,
    bool allFields = false,

    // Parameters
    bool? idParameter,

    // Fields
    // User fields
    bool? userIdField,
    bool? userUsernameField,
    bool? userBioField,
    bool? userProfilePicField,
    bool? userAddressField,
    bool? userIsOnlineField,
    bool? userLastSeenAtField,
    bool? userMemberSinceField,
    bool? userPostedAdCountField,
    bool? userAggregateRatingField,

    // Followers fields
    bool? followerIdField,

    // Others reviews fields
    bool? othersReviewRatingField,
    bool? othersReviewTextField,
    bool? othersReviewCreatedAtField,

    // Others reviews user fields
    bool? othersReviewUserUsernameField,

    // Connected devices fields
    bool? deviceIdField,
    bool? deviceDeviceTypeField,
    bool? deviceSessionTitleField,
    bool? deviceAdditionalInfoField,
    bool? deviceIsCurrentField,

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
  }) {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    if ((idParameter == true) || (allParameters == true && idParameter != false)) {
      variables.add('\$id: Int!');
      arguments.add('id: \$id');
    }

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    // Fields
    final fields = <GraphQLField>[];

    // User
    if ((userIdField == true) || (allFields == true && userIdField != false)) {
      fields.add(GraphQLUserField.id);
    }
    if ((userUsernameField == true) || (allFields == true && userUsernameField != false)) {
      fields.add(GraphQLUserField.username);
    }
    if ((userBioField == true) || (allFields == true && userBioField != false)) {
      fields.add(GraphQLUserField.bio);
    }
    if ((userProfilePicField == true) || (allFields == true && userProfilePicField != false)) {
      fields.add(GraphQLUserField.profilePic);
    }
    if ((userAddressField == true) || (allFields == true && userAddressField != false)) {
      fields.add(GraphQLUserField.address);
    }
    if ((userIsOnlineField == true) || (allFields == true && userIsOnlineField != false)) {
      fields.add(GraphQLUserField.isOnline);
    }
    if ((userLastSeenAtField == true) || (allFields == true && userLastSeenAtField != false)) {
      fields.add(GraphQLUserField.lastSeenAt);
    }
    if ((userMemberSinceField == true) || (allFields == true && userMemberSinceField != false)) {
      fields.add(GraphQLUserField.memberSince);
    }
    if ((userPostedAdCountField == true) || (allFields == true && userPostedAdCountField != false)) {
      fields.add(GraphQLUserField.postedAdCount);
    }
    if ((userAggregateRatingField == true) || (allFields == true && userAggregateRatingField != false)) {
      fields.add(GraphQLUserField.aggregateRating);
    }

    // Posted ads
    if ((postedAdIdField == true) || (allFields == true && postedAdIdField != false)) {
      fields.add(GraphQLUserPostedAdField.id);
    }
    if ((postedAdTitleField == true) || (allFields == true && postedAdTitleField != false)) {
      fields.add(GraphQLUserPostedAdField.title);
    }
    if ((postedAdPriceField == true) || (allFields == true && postedAdPriceField != false)) {
      fields.add(GraphQLUserPostedAdField.price);
    }
    if ((postedAdLocationField == true) || (allFields == true && postedAdLocationField != false)) {
      fields.add(GraphQLUserPostedAdField.location);
    }
    if ((postedAdIsFavoritedField == true) || (allFields == true && postedAdIsFavoritedField != false)) {
      fields.add(GraphQLUserPostedAdField.isFavorited);
    }
    if ((postedAdPublishedAtField == true) || (allFields == true && postedAdPublishedAtField != false)) {
      fields.add(GraphQLUserPostedAdField.publishedAt);
    }
    if ((postedAdFormattedPublishedAtField == true) ||
        (allFields == true && postedAdFormattedPublishedAtField != false)) {
      fields.add(GraphQLUserPostedAdField.formattedPublishedAt);
    }

    // Posted ad category
    if ((postedAdCategoryIdField == true) || (allFields == true && postedAdCategoryIdField != false)) {
      fields.add(GraphQLUserPostedAdCategoryField.id);
    }
    if ((postedAdCategoryParentCategoryIdField == true) ||
        (allFields == true && postedAdCategoryParentCategoryIdField != false)) {
      fields.add(GraphQLUserPostedAdCategoryField.parentCategoryId);
    }
    if ((postedAdCategoryTitleField == true) ||
        (allFields == true && postedAdCategoryTitleField != false)) {
      fields.add(GraphQLUserPostedAdCategoryField.title);
    }

    // Posted ad boosts
    if ((postedAdBoostTypeField == true) || (allFields == true && postedAdBoostTypeField != false)) {
      fields.add(GraphQLUserPostedAdBoostField.type);
    }

    // Posted ad images
    if ((postedAdImageUriField == true) || (allFields == true && postedAdImageUriField != false)) {
      fields.add(GraphQLUserPostedAdImageField.uri);
    }

    // Followers
    if ((followerIdField == true) || (allFields == true && followerIdField != false)) {
      fields.add(GraphQLUserFollowerField.id);
    }

    // Others reviews
    if ((othersReviewRatingField == true) || (allFields == true && othersReviewRatingField != false)) {
      fields.add(GraphQLUserOthersReviewField.rating);
    }
    if ((othersReviewTextField == true) || (allFields == true && othersReviewTextField != false)) {
      fields.add(GraphQLUserOthersReviewField.text);
    }
    if ((othersReviewCreatedAtField == true) ||
        (allFields == true && othersReviewCreatedAtField != false)) {
      fields.add(GraphQLUserOthersReviewField.createdAt);
    }

    // Others reviews user
    if ((othersReviewUserUsernameField == true) ||
        (allFields == true && othersReviewUserUsernameField != false)) {
      fields.add(GraphQLUserOthersReviewUserField.username);
    }

    // Connected devices
    if ((deviceIdField == true) || (allFields == true && deviceIdField != false)) {
      fields.add(GraphQLUserConnectedDeviceField.id);
    }
    if ((deviceDeviceTypeField == true) || (allFields == true && deviceDeviceTypeField != false)) {
      fields.add(GraphQLUserConnectedDeviceField.deviceType);
    }
    if ((deviceSessionTitleField == true) || (allFields == true && deviceSessionTitleField != false)) {
      fields.add(GraphQLUserConnectedDeviceField.sessionTitle);
    }
    if ((deviceAdditionalInfoField == true) ||
        (allFields == true && deviceAdditionalInfoField != false)) {
      fields.add(GraphQLUserConnectedDeviceField.additionalInfo);
    }
    if ((deviceIsCurrentField == true) || (allFields == true && deviceIsCurrentField != false)) {
      fields.add(GraphQLUserConnectedDeviceField.isCurrent);
    }

    final selectedFields = GraphQLField.buildSelectionSet(
      fields: fields,
    );

    return '''
query user($variableString) {
  user($argumentString) {
$selectedFields
  }
}''';
  }

  static String followedUsers({
    bool allFields = false,

    // Fields
    // User fields
    bool? userIdField,
    bool? userUsernameField,
    bool? userProfilePicField,
    bool? userLastSeenAtField,
    bool? userPostedAdCountField,
    bool? userAggregateRatingField,

    // User others reviews
    bool? userOthersReviewRatingField,
    bool? userOthersReviewTextField,
    bool? userOthersReviewCreatedAtField,

    // User others reviews user
    bool? userOthersReviewUsernameField,

    // Posted Ads fields
    bool? postedAdIdField,
    bool? postedAdTitleField,
    bool? postedAdPriceField,
    bool? postedAdLocationField,
    bool? postedAdStatusField,
    bool? postedAdIsFavoritedField,
    bool? postedAdCreatedAtField,
    bool? postedAdFormattedPublishedAtField,

    // Posted ads user fields
    bool? postedAdUserIdField,

    // Posted ad category fields
    bool? postedAdCategoryTitleField,

    // Posted ad image fields
    bool? postedAdImageUriField,
  }) {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$followerId: Int!');
    arguments.add('followerId: \$followerId');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    // Fields
    final fields = <GraphQLField>[];

    // User
    if ((userIdField == true) || (allFields == true && userIdField != false)) {
      fields.add(GraphQLUserField.id);
    }
    if ((userUsernameField == true) || (allFields == true && userUsernameField != false)) {
      fields.add(GraphQLUserField.username);
    }
    if ((userProfilePicField == true) || (allFields == true && userProfilePicField != false)) {
      fields.add(GraphQLUserField.profilePic);
    }
    if ((userLastSeenAtField == true) || (allFields == true && userLastSeenAtField != false)) {
      fields.add(GraphQLUserField.lastSeenAt);
    }
    if ((userPostedAdCountField == true) || (allFields == true && userPostedAdCountField != false)) {
      fields.add(GraphQLUserField.postedAdCount);
    }
    if ((userAggregateRatingField == true) || (allFields == true && userAggregateRatingField != false)) {
      fields.add(GraphQLUserField.aggregateRating);
    }

    // User others reviews
    if ((userOthersReviewRatingField == true) ||
        (allFields == true && userOthersReviewRatingField != false)) {
      fields.add(GraphQLFollowedUserOthersReviewField.rating);
    }
    if ((userOthersReviewTextField == true) ||
        (allFields == true && userOthersReviewTextField != false)) {
      fields.add(GraphQLFollowedUserOthersReviewField.text);
    }
    if ((userOthersReviewCreatedAtField == true) ||
        (allFields == true && userOthersReviewCreatedAtField != false)) {
      fields.add(GraphQLFollowedUserOthersReviewField.createdAt);
    }

    // User others reviews user
    if ((userOthersReviewUsernameField == true) ||
        (allFields == true && userOthersReviewUsernameField != false)) {
      fields.add(GraphQLFollowedUserOthersReviewUserField.username);
    }

    // Posted ads
    if ((postedAdIdField == true) || (allFields == true && postedAdIdField != false)) {
      fields.add(GraphQLUserPostedAdField.id);
    }
    if ((postedAdTitleField == true) || (allFields == true && postedAdTitleField != false)) {
      fields.add(GraphQLUserPostedAdField.title);
    }
    if ((postedAdPriceField == true) || (allFields == true && postedAdPriceField != false)) {
      fields.add(GraphQLUserPostedAdField.price);
    }
    if ((postedAdLocationField == true) || (allFields == true && postedAdLocationField != false)) {
      fields.add(GraphQLUserPostedAdField.location);
    }
    if ((postedAdStatusField == true) || (allFields == true && postedAdStatusField != false)) {
      fields.add(GraphQLUserPostedAdField.status);
    }
    if ((postedAdIsFavoritedField == true) || (allFields == true && postedAdIsFavoritedField != false)) {
      fields.add(GraphQLUserPostedAdField.isFavorited);
    }
    if ((postedAdCreatedAtField == true) || (allFields == true && postedAdCreatedAtField != false)) {
      fields.add(GraphQLUserPostedAdField.createdAt);
    }
    if ((postedAdFormattedPublishedAtField == true) ||
        (allFields == true && postedAdFormattedPublishedAtField != false)) {
      fields.add(GraphQLUserPostedAdField.formattedPublishedAt);
    }

    // Posted ad user
    if ((postedAdUserIdField == true) || (allFields == true && postedAdUserIdField != false)) {
      fields.add(GraphQLUserPostedAdUserField.id);
    }

    // Posted ad category
    if ((postedAdCategoryTitleField == true) ||
        (allFields == true && postedAdCategoryTitleField != false)) {
      fields.add(GraphQLUserPostedAdCategoryField.title);
    }

    // Posted ad images
    if ((postedAdImageUriField == true) || (allFields == true && postedAdImageUriField != false)) {
      fields.add(GraphQLUserPostedAdImageField.uri);
    }

    final selectedFields = GraphQLField.buildSelectionSet(
      fields: fields,
    );

    return '''
query followedUsers($variableString) {
  followedUsers($argumentString) {
$selectedFields
  }
}''';
  }

  static String checkUserPassword({
    bool all = false,
    bool? id,
    bool? password,
  }) {
    final variables = <String>[];
    final arguments = <String>[];

    if ((id == true) || (all == true && id != false)) {
      variables.add('\$id: Int!');
      arguments.add('id: \$id');
    }
    if ((password == true) || (all == true && password != false)) {
      variables.add('\$password: String!');
      arguments.add('password: \$password');
    }

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      query checkUserPassword($variableString) {
        checkUserPassword($argumentString) {
          status
          message
        }
      }
    ''';
  }
}