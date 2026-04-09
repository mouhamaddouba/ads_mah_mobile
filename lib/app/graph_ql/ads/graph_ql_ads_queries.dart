import 'package:ads_mah_mobile/app/graph_ql/ads/fields/graph_ql_ad_user_follower_field.dart';

import '../graph_ql_field.dart';
import 'fields/graph_ql_ad_ad_boost_field.dart';
import 'fields/graph_ql_ad_ad_category_field.dart';
import 'fields/graph_ql_ad_ad_field.dart';
import 'fields/graph_ql_ad_ad_image_field.dart';
import 'fields/graph_ql_ad_ad_user_field.dart';
import 'fields/graph_ql_ad_area_field.dart';
import 'fields/graph_ql_ad_boost_field.dart';
import 'fields/graph_ql_ad_category_field.dart';
import 'fields/graph_ql_ad_category_parent_category_field.dart';
import 'fields/graph_ql_ad_city_field.dart';
import 'fields/graph_ql_ad_field.dart';
import 'fields/graph_ql_ad_governorate_field.dart';
import 'fields/graph_ql_ad_image_field.dart';
import 'fields/graph_ql_ad_relevant_ad_boost_field.dart';
import 'fields/graph_ql_ad_relevant_ad_category_field.dart';
import 'fields/graph_ql_ad_relevant_ad_field.dart';
import 'fields/graph_ql_ad_relevant_ad_image_field.dart';
import 'fields/graph_ql_ad_spec_category_spec_field.dart';
import 'fields/graph_ql_ad_spec_field.dart';
import 'fields/graph_ql_ad_user_field.dart';
import 'fields/graph_ql_ad_user_others_review_field.dart';
import 'fields/graph_ql_ad_user_others_review_user_field.dart';

class GraphQLAdsQueries {
  static String ads({
    bool allParameters = false,
    bool allFields = false,

    // Parameters
    bool? categoryIdParameter,
    bool? userIdParameter,
    bool? statusParameter,

    // Fields
    // Ad
    bool? adIdField,
    bool? adTitleField,
    bool? adPriceField,
    bool? adLocationField,
    bool? adDescriptionField,
    bool? adStatusField,
    bool? adTypeField,
    bool? adFavoritesCountField,
    bool? adViewsField,
    bool? adIsFavoritedField,
    bool? adPublishedAtField,
    bool? adFormattedPublishedAtField,
    bool? adCreatedAtField,
    bool? adFormattedCreatedAt,

    // Ad user
    bool? userUsernameField,
    bool? userProfilePicField,
    bool? userAggregateRatingField,

    // Ad user others reviews
    bool? userOthersReviewsRatingField,
    bool? userOthersReviewsTextField,
    bool? userOthersReviewsCreatedAtField,

    // Ad user others reviews user
    bool? userOthersReviewsUserUsernameField,

    // Ad category
    bool? categoryIdField,
    bool? categoryTitleField,
    bool? categoryHierarchyRankField,

    // Ad specs
    bool? specValueField,
    bool? specCategorySpecIdField,

    // Ad boosts
    bool? boostsTypeField,

    // Ad images
    bool? imagesUriField,

    // Ad governorate
    bool? adGovernorateIdField,
    bool? adGovernorateNameField,

    // Ad city
    bool? adCityIdField,
    bool? adCityNameField,

    // Ad area
    bool? adAreaIdField,
    bool? adAreaNameField,
  }) {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    if ((statusParameter == true) || (allParameters && statusParameter != false)) {
      variables.add('\$status: String');
      arguments.add('status: \$status');
    }

    if ((categoryIdParameter == true) || (allParameters && categoryIdParameter != false)) {
      variables.add('\$categoryId: Int');
      arguments.add('categoryId: \$categoryId');
    }

    if ((userIdParameter == true) || (allParameters && userIdParameter != false)) {
      variables.add('\$userId: Int');
      arguments.add('userId: \$userId');
    }

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    // Fields
    final fields = <GraphQLField>[];

    // Ad
    if ((adIdField == true) || (allFields && adIdField != false)) {
      fields.add(GraphQLAdField.id);
    }
    if ((adTitleField == true) || (allFields && adTitleField != false)) {
      fields.add(GraphQLAdField.title);
    }
    if ((adPriceField == true) || (allFields && adPriceField != false)) {
      fields.add(GraphQLAdField.price);
    }
    if ((adLocationField == true) || (allFields && adLocationField != false)) {
      fields.add(GraphQLAdField.address);
    }
    if ((adDescriptionField == true) || (allFields && adDescriptionField != false)) {
      fields.add(GraphQLAdField.description);
    }
    if ((adStatusField == true) || (allFields && adStatusField != false)) {
      fields.add(GraphQLAdField.status);
    }
    if ((adTypeField == true) || (allFields && adTypeField != false)) {
      fields.add(GraphQLAdField.type);
    }
    if ((adFavoritesCountField == true) || (allFields && adFavoritesCountField != false)) {
      fields.add(GraphQLAdField.favoritesCount);
    }
    if ((adViewsField == true) || (allFields && adViewsField != false)) {
      fields.add(GraphQLAdField.views);
    }
    if ((adIsFavoritedField == true) || (allFields && adIsFavoritedField != false)) {
      fields.add(GraphQLAdField.isFavorited);
    }
    if ((adPublishedAtField == true) || (allFields && adPublishedAtField != false)) {
      fields.add(GraphQLAdField.publishedAt);
    }
    if ((adFormattedPublishedAtField == true) || (allFields && adFormattedPublishedAtField != false)) {
      fields.add(GraphQLAdField.formattedPublishedAt);
    }
    if ((adCreatedAtField == true) || (allFields && adCreatedAtField != false)) {
      fields.add(GraphQLAdField.createdAt);
    }
    if ((adFormattedCreatedAt == true) || (allFields && adFormattedCreatedAt != false)) {
      fields.add(GraphQLAdField.formattedCreatedAt);
    }

    // Ad user
    if ((userUsernameField == true) || (allFields && userUsernameField != false)) {
      fields.add(GraphQLAdUserField.username);
    }
    if ((userProfilePicField == true) || (allFields && userProfilePicField != false)) {
      fields.add(GraphQLAdUserField.profilePic);
    }
    if ((userAggregateRatingField == true) || (allFields && userAggregateRatingField != false)) {
      fields.add(GraphQLAdUserField.aggregateRating);
    }

    // Ad user others reviews
    if ((userOthersReviewsRatingField == true) || (allFields && userOthersReviewsRatingField != false)) {
      fields.add(GraphQLAdUserOthersReviewField.rating);
    }
    if ((userOthersReviewsTextField == true) || (allFields && userOthersReviewsTextField != false)) {
      fields.add(GraphQLAdUserOthersReviewField.text);
    }
    if ((userOthersReviewsCreatedAtField == true) || (allFields && userOthersReviewsCreatedAtField != false)) {
      fields.add(GraphQLAdUserOthersReviewField.createdAt);
    }

    // Ad user others reviews user
    if ((userOthersReviewsUserUsernameField == true) || (allFields && userOthersReviewsUserUsernameField != false)) {
      fields.add(GraphQLAdUserOthersReviewUserField.username);
    }

    // Ad category
    if ((categoryIdField == true) || (allFields && categoryIdField != false)) {
      fields.add(GraphQLAdCategoryField.id);
    }
    if ((categoryTitleField == true) || (allFields && categoryTitleField != false)) {
      fields.add(GraphQLAdCategoryField.title);
    }
    if ((categoryHierarchyRankField == true) || (allFields && categoryHierarchyRankField != false)) {
      fields.add(GraphQLAdCategoryField.hierarchyRank);
    }

    // Ad specs
    if ((specValueField == true) || (allFields && specValueField != false)) {
      fields.add(GraphQLAdSpecField.value);
    }
    if ((specCategorySpecIdField == true) || (allFields && specCategorySpecIdField != false)) {
      fields.add(GraphQLAdSpecField.categorySpecId);
    }

    // Ad boosts
    if ((boostsTypeField == true) || (allFields && boostsTypeField != false)) {
      fields.add(GraphQLAdBoostField.type);
    }

    // Ad images
    if ((imagesUriField == true) || (allFields && imagesUriField != false)) {
      fields.add(GraphQLAdImageField.uri);
    }

    // Ad governorate
    if ((adGovernorateIdField == true) || (allFields && adGovernorateIdField != false)) {
      fields.add(GraphQLAdGovernorateField.id);
    }
    if ((adGovernorateNameField == true) || (allFields && adGovernorateNameField != false)) {
      fields.add(GraphQLAdGovernorateField.nameField);
    }

    // Ad city
    if ((adCityIdField == true) || (allFields && adCityIdField != false)) {
      fields.add(GraphQLAdCityField.id);
    }
    if ((adCityNameField == true) || (allFields && adCityNameField != false)) {
      fields.add(GraphQLAdCityField.nameField);
    }

    // Ad area
    if ((adAreaIdField == true) || (allFields && adAreaIdField != false)) {
      fields.add(GraphQLAdAreaField.id);
    }
    if ((adAreaNameField == true) || (allFields && adAreaNameField != false)) {
      fields.add(GraphQLAdAreaField.nameField);
    }

    final selectedFields = GraphQLField.buildSelectionSet(
      fields: fields,
    );

    return '''
query ads($variableString) {
  ads($argumentString) {
$selectedFields
  }
}''';
  }

  static String ad({
    bool allFields = false,

    // Fields
    // Ad
    bool? adIdField,
    bool? adExistingChatIdField,
    bool? adTitleField,
    bool? adTypeField,
    bool? adPriceField,
    bool? adLocationField,
    bool? adStatusField,
    bool? adDescriptionField,
    bool? adIsFavoritedField,
    bool? adFavoritesCountField,
    bool? adCreatedAtField,
    bool? adFormattedCreatedAt,
    bool? adPublishedAtField,
    bool? adFormattedPublishedAtField,

    // Ad user
    bool? userIdField,
    bool? userUsernameField,
    bool? userProfilePicField,
    bool? userMemberSinceField,
    bool? userLastSeenAtField,
    bool? userPostedAdCountField,
    bool? userIsOnlineField,
    bool? userAggregateRatingField,

    // Ad user others reviews
    bool? userOthersReviewsRatingField,
    bool? userOthersReviewsTextField,
    bool? userOthersReviewsCreatedAtField,

    // Ad user others reviews user
    bool? userOthersReviewsUserUsernameField,

    // Ad user followers
    bool? userFollowerIdField,

    // Ad category
    bool? categoryIdField,
    bool? categoryTitleField,
    bool? categoryHierarchyRankField,

    // Ad parent category
    bool? parentCategoryIdField,
    bool? parentCategoryTitleField,

    // Ad specs
    bool? specValueField,
    bool? specCategorySpecIdField,

    // Ad spec category
    bool? specCategoryIdField,
    bool? specCategoryTitleField,
    bool? specCategoryValueTypeField,
    bool? specCategoryMeasurementUnitField,

    // Ad relevant ads
    bool? relevantAdIdField,
    bool? relevantAdTitleField,
    bool? relevantAdPriceField,
    bool? relevantAdLocationField,
    bool? relevantAdIsFavoritedField,
    bool? relevantAdFormattedPublishedAtField,

    // Ad relevant ad category
    bool? relevantAdCategoryIdField,
    bool? relevantAdCategoryTitleField,

    // Ad relevant ad images
    bool? relevantAdImageUriField,

    // Ad relevant ad boosts
    bool? relevantAdBoostTypeField,

    // Ad images
    bool? imagesUriField,

    // Ad governorate
    bool? adGovernorateIdField,
    bool? adGovernorateNameField,

    // Ad city
    bool? adCityIdField,
    bool? adCityNameField,

    // Ad area
    bool? adAreaIdField,
    bool? adAreaNameField,
  }) {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$id: Int!');
    arguments.add('id: \$id');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    // Fields
    final fields = <GraphQLField>[];

    // Ad
    if ((adIdField == true) || (allFields && adIdField != false)) {
      fields.add(GraphQLAdField.id);
    }
    if ((adExistingChatIdField == true) || (allFields && adExistingChatIdField != false)) {
      fields.add(GraphQLAdField.existingChatId);
    }
    if ((adTitleField == true) || (allFields && adTitleField != false)) {
      fields.add(GraphQLAdField.title);
    }
    if ((adPriceField == true) || (allFields && adPriceField != false)) {
      fields.add(GraphQLAdField.price);
    }
    if ((adTypeField == true) || (allFields && adTypeField != false)) {
      fields.add(GraphQLAdField.type);
    }
    if ((adLocationField == true) || (allFields && adLocationField != false)) {
      fields.add(GraphQLAdField.address);
    }
    if ((adDescriptionField == true) || (allFields && adDescriptionField != false)) {
      fields.add(GraphQLAdField.description);
    }
    if ((adStatusField == true) || (allFields && adStatusField != false)) {
      fields.add(GraphQLAdField.status);
    }
    if ((adIsFavoritedField == true) || (allFields && adIsFavoritedField != false)) {
      fields.add(GraphQLAdField.isFavorited);
    }
    if ((adFavoritesCountField == true) || (allFields && adFavoritesCountField != false)) {
      fields.add(GraphQLAdField.favoritesCount);
    }
    if ((adPublishedAtField == true) || (allFields && adPublishedAtField != false)) {
      fields.add(GraphQLAdField.publishedAt);
    }
    if ((adFormattedPublishedAtField == true) || (allFields && adFormattedPublishedAtField != false)) {
      fields.add(GraphQLAdField.formattedPublishedAt);
    }
    if ((adCreatedAtField == true) || (allFields && adCreatedAtField != false)) {
      fields.add(GraphQLAdField.createdAt);
    }
    if ((adFormattedCreatedAt == true) || (allFields && adFormattedCreatedAt != false)) {
      fields.add(GraphQLAdField.formattedCreatedAt);
    }

    // Ad user
    if ((userIdField == true) || (allFields && userIdField != false)) {
      fields.add(GraphQLAdUserField.id);
    }
    if ((userUsernameField == true) || (allFields && userUsernameField != false)) {
      fields.add(GraphQLAdUserField.username);
    }
    if ((userProfilePicField == true) || (allFields && userProfilePicField != false)) {
      fields.add(GraphQLAdUserField.profilePic);
    }
    if ((userMemberSinceField == true) || (allFields && userMemberSinceField != false)) {
      fields.add(GraphQLAdUserField.memberSince);
    }
    if ((userLastSeenAtField == true) || (allFields && userLastSeenAtField != false)) {
      fields.add(GraphQLAdUserField.lastSeenAt);
    }
    if ((userPostedAdCountField == true) || (allFields && userPostedAdCountField != false)) {
      fields.add(GraphQLAdUserField.postedAdCount);
    }
    if ((userIsOnlineField == true) || (allFields && userIsOnlineField != false)) {
      fields.add(GraphQLAdUserField.isOnline);
    }
    if ((userAggregateRatingField == true) || (allFields && userAggregateRatingField != false)) {
      fields.add(GraphQLAdUserField.aggregateRating);
    }

    // Ad user others reviews
    if ((userOthersReviewsRatingField == true) || (allFields && userOthersReviewsRatingField != false)) {
      fields.add(GraphQLAdUserOthersReviewField.rating);
    }
    if ((userOthersReviewsTextField == true) || (allFields && userOthersReviewsTextField != false)) {
      fields.add(GraphQLAdUserOthersReviewField.text);
    }
    if ((userOthersReviewsCreatedAtField == true) || (allFields && userOthersReviewsCreatedAtField != false)) {
      fields.add(GraphQLAdUserOthersReviewField.createdAt);
    }

    // Ad user others reviews user
    if ((userOthersReviewsUserUsernameField == true) || (allFields && userOthersReviewsUserUsernameField != false)) {
      fields.add(GraphQLAdUserOthersReviewUserField.username);
    }

    // Ad user followers
    if ((userFollowerIdField == true) || (allFields && userFollowerIdField != false)) {
      fields.add(GraphQLAdUserFollowerField.id);
    }

    // Ad category
    if ((categoryIdField == true) || (allFields && categoryIdField != false)) {
      fields.add(GraphQLAdCategoryField.id);
    }
    if ((categoryTitleField == true) || (allFields && categoryTitleField != false)) {
      fields.add(GraphQLAdCategoryField.title);
    }
    if ((categoryHierarchyRankField == true) || (allFields && categoryHierarchyRankField != false)) {
      fields.add(GraphQLAdCategoryField.hierarchyRank);
    }

    // Ad parent category
    if ((parentCategoryIdField == true) || (allFields && parentCategoryIdField != false)) {
      fields.add(GraphQLAdCategoryParentCategoryField.id);
    }
    if ((parentCategoryTitleField == true) || (allFields && parentCategoryTitleField != false)) {
      fields.add(GraphQLAdCategoryParentCategoryField.title);
    }

    // Ad specs
    if ((specValueField == true) || (allFields && specValueField != false)) {
      fields.add(GraphQLAdSpecField.value);
    }
    if ((specCategorySpecIdField == true) || (allFields && specCategorySpecIdField != false)) {
      fields.add(GraphQLAdSpecField.categorySpecId);
    }

    // Ad spec category
    if ((specCategoryIdField == true) || (allFields && specCategoryIdField != false)) {
      fields.add(GraphQLAdSpecCategorySpecField.id);
    }
    if ((specCategoryTitleField == true) || (allFields && specCategoryTitleField != false)) {
      fields.add(GraphQLAdSpecCategorySpecField.title);
    }
    if ((specCategoryValueTypeField == true) || (allFields && specCategoryValueTypeField != false)) {
      fields.add(GraphQLAdSpecCategorySpecField.valueType);
    }
    if ((specCategoryMeasurementUnitField == true) || (allFields && specCategoryMeasurementUnitField != false)) {
      fields.add(GraphQLAdSpecCategorySpecField.measurementUnit);
    }

    // Ad relevant ads
    if ((relevantAdIdField == true) || (allFields && relevantAdIdField != false)) {
      fields.add(GraphQLAdRelevantAdField.id);
    }
    if ((relevantAdTitleField == true) || (allFields && relevantAdTitleField != false)) {
      fields.add(GraphQLAdRelevantAdField.title);
    }
    if ((relevantAdPriceField == true) || (allFields && relevantAdPriceField != false)) {
      fields.add(GraphQLAdRelevantAdField.price);
    }
    if ((relevantAdLocationField == true) || (allFields && relevantAdLocationField != false)) {
      fields.add(GraphQLAdRelevantAdField.address);
    }
    if ((relevantAdIsFavoritedField == true) || (allFields && relevantAdIsFavoritedField != false)) {
      fields.add(GraphQLAdRelevantAdField.isFavorited);
    }
    if ((relevantAdFormattedPublishedAtField == true) || (allFields && relevantAdFormattedPublishedAtField != false)) {
      fields.add(GraphQLAdRelevantAdField.formattedPublishedAt);
    }

    // Ad relevant ad category
    if ((relevantAdCategoryIdField == true) || (allFields && relevantAdCategoryIdField != false)) {
      fields.add(GraphQLAdRelevantAdCategoryField.id);
    }
    if ((relevantAdCategoryTitleField == true) || (allFields && relevantAdCategoryTitleField != false)) {
      fields.add(GraphQLAdRelevantAdCategoryField.title);
    }

    // Ad relevant ad images
    if ((relevantAdImageUriField == true) || (allFields && relevantAdImageUriField != false)) {
      fields.add(GraphQLAdRelevantAdImageField.uri);
    }

    // Ad relevant ad boosts
    if ((relevantAdBoostTypeField == true) || (allFields && relevantAdBoostTypeField != false)) {
      fields.add(GraphQLAdRelevantAdBoostField.type);
    }

    // Ad images
    if ((imagesUriField == true) || (allFields && imagesUriField != false)) {
      fields.add(GraphQLAdImageField.uri);
    }

    // Ad governorate
    if ((adGovernorateIdField == true) || (allFields && adGovernorateIdField != false)) {
      fields.add(GraphQLAdGovernorateField.id);
    }
    if ((adGovernorateNameField == true) || (allFields && adGovernorateNameField != false)) {
      fields.add(GraphQLAdGovernorateField.nameField);
    }

    // Ad city
    if ((adCityIdField == true) || (allFields && adCityIdField != false)) {
      fields.add(GraphQLAdCityField.id);
    }
    if ((adCityNameField == true) || (allFields && adCityNameField != false)) {
      fields.add(GraphQLAdCityField.nameField);
    }

    // Ad area
    if ((adAreaIdField == true) || (allFields && adAreaIdField != false)) {
      fields.add(GraphQLAdAreaField.id);
    }
    if ((adAreaNameField == true) || (allFields && adAreaNameField != false)) {
      fields.add(GraphQLAdAreaField.nameField);
    }

    final selectedFields = GraphQLField.buildSelectionSet(fields: fields);

    return '''
query ad($variableString) {
  ad($argumentString) {
$selectedFields
  }
}''';
  }

  static String favoritedAds({
    bool allFields = false,

    // Fields
    // Ad
    bool? adIdField,
    bool? adTitleField,
    bool? adPriceField,
    bool? adLocationField,
    bool? adStatusField,
    bool? adIsFavoritedField,
    bool? adCreatedAtField,
    bool? adFormattedCreatedAtField,
    bool? adPublishedAtField,
    bool? adFormattedPublishedAtField,

    // Ad category
    bool? categoryTitleField,

    // Ad images
    bool? imagesUriField,
  }) {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$userId: Int!');
    arguments.add('userId: \$userId');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    // Fields
    final fields = <GraphQLField>[];

    // Ad
    if ((adIdField == true) || (allFields && adIdField != false)) {
      fields.add(GraphQLAdField.id);
    }
    if ((adTitleField == true) || (allFields && adTitleField != false)) {
      fields.add(GraphQLAdField.title);
    }
    if ((adPriceField == true) || (allFields && adPriceField != false)) {
      fields.add(GraphQLAdField.price);
    }
    if ((adLocationField == true) || (allFields && adLocationField != false)) {
      fields.add(GraphQLAdField.address);
    }
    if ((adStatusField == true) || (allFields && adStatusField != false)) {
      fields.add(GraphQLAdField.status);
    }
    if ((adIsFavoritedField == true) || (allFields && adIsFavoritedField != false)) {
      fields.add(GraphQLAdField.isFavorited);
    }
    if ((adCreatedAtField == true) || (allFields && adCreatedAtField != false)) {
      fields.add(GraphQLAdField.createdAt);
    }
    if ((adFormattedCreatedAtField == true) || (allFields && adFormattedCreatedAtField != false)) {
      fields.add(GraphQLAdField.createdAt);
    }
    if ((adPublishedAtField == true) || (allFields && adPublishedAtField != false)) {
      fields.add(GraphQLAdField.publishedAt);
    }
    if ((adFormattedPublishedAtField == true) || (allFields && adFormattedPublishedAtField != false)) {
      fields.add(GraphQLAdField.formattedPublishedAt);
    }

    // Ad category
    if ((categoryTitleField == true) || (allFields && categoryTitleField != false)) {
      fields.add(GraphQLAdCategoryField.title);
    }

    // Ad images
    if ((imagesUriField == true) || (allFields && imagesUriField != false)) {
      fields.add(GraphQLAdImageField.uri);
    }

    final selectedFields = GraphQLField.buildSelectionSet(fields: fields);

    return '''
query favoritedAds($variableString) {
  favoritedAds($argumentString) {
$selectedFields
  }
}''';
  }

  static String filteredAds({
    bool allFields = false,

    // Fields
    // ads
    bool? adsTotalCountField,

    // ads ad
    bool? adsAdIdField,
    bool? adsAdTitleField,
    bool? adsAdPriceField,
    bool? adsAdLocationField,
    bool? adsAdStatusField,
    bool? adsAdIsFavoritedField,
    bool? adsAdCreatedAtField,
    bool? adsAdFormattedCreatedAtField,
    bool? adsAdPublishedAtField,
    bool? adsAdFormattedPublishedAtField,

    // ads ad user
    bool? adsAdUserUsernameField,
    bool? adsAdUserProfilePicField,

    // ads ad category
    bool? adsAdCategoryTitleField,

    // ads ad boosts
    bool? adsAdBoostsTypeField,

    // ads ad images
    bool? adsAdImagesUriField,
  }) {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$offset: Int!');
    arguments.add('offset: \$offset');

    variables.add('\$categoryId: Int');
    arguments.add('categoryId: \$categoryId');

    variables.add('\$governorateId: Int');
    arguments.add('governorateId: \$governorateId');

    variables.add('\$cityId: Int');
    arguments.add('cityId: \$cityId');

    variables.add('\$areaId: Int');
    arguments.add('areaId: \$areaId');

    variables.add('\$title: String');
    arguments.add('title: \$title');

    variables.add('\$defaultFilters: String');
    arguments.add('defaultFilters: \$defaultFilters');

    variables.add('\$customFilters: String');
    arguments.add('customFilters: \$customFilters');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    // Fields
    final fields = <GraphQLField>[];

    // Ads
    if ((adsTotalCountField == true) || (allFields && adsTotalCountField != false)) {
      fields.add(GraphQLAdField.totalCount);
    }

    // Ads ad
    if ((adsAdIdField == true) || (allFields && adsAdIdField != false)) {
      fields.add(GraphQLAdAdField.id);
    }
    if ((adsAdTitleField == true) || (allFields && adsAdTitleField != false)) {
      fields.add(GraphQLAdAdField.title);
    }
    if ((adsAdPriceField == true) || (allFields && adsAdPriceField != false)) {
      fields.add(GraphQLAdAdField.price);
    }
    if ((adsAdLocationField == true) || (allFields && adsAdLocationField != false)) {
      fields.add(GraphQLAdAdField.address);
    }
    if ((adsAdStatusField == true) || (allFields && adsAdStatusField != false)) {
      fields.add(GraphQLAdAdField.status);
    }
    if ((adsAdIsFavoritedField == true) || (allFields && adsAdIsFavoritedField != false)) {
      fields.add(GraphQLAdAdField.isFavorited);
    }
    if ((adsAdCreatedAtField == true) || (allFields && adsAdCreatedAtField != false)) {
      fields.add(GraphQLAdAdField.createdAt);
    }
    if ((adsAdFormattedCreatedAtField == true) || (allFields && adsAdFormattedCreatedAtField != false)) {
      fields.add(GraphQLAdAdField.formattedCreatedAt);
    }
    if ((adsAdPublishedAtField == true) || (allFields && adsAdPublishedAtField != false)) {
      fields.add(GraphQLAdAdField.publishedAt);
    }
    if ((adsAdFormattedPublishedAtField == true) || (allFields && adsAdFormattedPublishedAtField != false)) {
      fields.add(GraphQLAdAdField.formattedPublishedAt);
    }

    // Ads ad user
    if ((adsAdUserUsernameField == true) || (allFields && adsAdUserUsernameField != false)) {
      fields.add(GraphQLAdAdUserField.username);
    }
    if ((adsAdUserProfilePicField == true) || (allFields && adsAdUserProfilePicField != false)) {
      fields.add(GraphQLAdAdUserField.profilePic);
    }

    // Ads ad category
    if ((adsAdCategoryTitleField == true) || (allFields && adsAdCategoryTitleField != false)) {
      fields.add(GraphQLAdAdCategoryField.title);
    }

    // Ads ad boosts
    if ((adsAdBoostsTypeField == true) || (allFields && adsAdBoostsTypeField != false)) {
      fields.add(GraphQLAdAdBoostField.type);
    }

    // Ads ad images
    if ((adsAdImagesUriField == true) || (allFields && adsAdImagesUriField != false)) {
      fields.add(GraphQLAdAdImageField.uri);
    }

    final selectedFields = GraphQLField.buildSelectionSet(fields: fields);

    return '''
query filteredAds($variableString) {
  filteredAds($argumentString) {
$selectedFields
  }
}''';
  }

  static String createAd() {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$userId: Int!');
    arguments.add('userId: \$userId');

    variables.add('\$categoryId: Int!');
    arguments.add('categoryId: \$categoryId');

    variables.add('\$type: String!');
    arguments.add('type: \$type');

    variables.add('\$price: String!');
    arguments.add('price: \$price');

    variables.add('\$title: String!');
    arguments.add('title: \$title');

    variables.add('\$status: String!');
    arguments.add('status: \$status');

    variables.add('\$description: String!');
    arguments.add('description: \$description');

    variables.add('\$governorateId: Int!');
    arguments.add('governorateId: \$governorateId');

    variables.add('\$cityId: Int!');
    arguments.add('cityId: \$cityId');

    variables.add('\$areaId: Int!');
    arguments.add('areaId: \$areaId');

    variables.add('\$categorySpecs: [String!]');
    arguments.add('categorySpecs: \$categorySpecs');

    variables.add('\$files: [Upload!]!');
    arguments.add('images: \$files');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
mutation createAd($variableString) {
  createAd($argumentString) {
    status
    message    
  }
}''';
  }

  static String updateAd() {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$id: Int!');
    arguments.add('id: \$id');

    variables.add('\$userId: Int!');
    arguments.add('userId: \$userId');

    variables.add('\$categoryId: Int!');
    arguments.add('categoryId: \$categoryId');

    variables.add('\$type: String!');
    arguments.add('type: \$type');

    variables.add('\$price: String!');
    arguments.add('price: \$price');

    variables.add('\$title: String!');
    arguments.add('title: \$title');

    variables.add('\$status: String!');
    arguments.add('status: \$status');

    variables.add('\$description: String!');
    arguments.add('description: \$description');

    variables.add('\$governorateId: Int!');
    arguments.add('governorateId: \$governorateId');

    variables.add('\$cityId: Int!');
    arguments.add('cityId: \$cityId');

    variables.add('\$areaId: Int!');
    arguments.add('areaId: \$areaId');

    variables.add('\$categorySpecs: [String!]');
    arguments.add('categorySpecs: \$categorySpecs');

    variables.add('\$files: [Upload!]!');
    arguments.add('images: \$files');

    variables.add('\$previews: [String!]!');
    arguments.add('imagePreviews: \$previews');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
mutation updateAd($variableString) {
  updateAd($argumentString) {
    status
    message    
  }
}''';
  }

  static String homeAds({
    bool allFields = false,

    // Fields
    // Ad
    bool? adIdField,
    bool? adTitleField,
    bool? adPriceField,
    bool? adLocationField,
    bool? adDescriptionField,
    bool? adStatusField,
    bool? adTypeField,
    bool? adFavoritesCountField,
    bool? adViewsField,
    bool? adIsFavoritedField,
    bool? adPublishedAtField,
    bool? adFormattedPublishedAtField,
    bool? adCreatedAtField,
    bool? adFormattedCreatedAt,

    // Ad user
    bool? userUsernameField,
    bool? userProfilePicField,
    bool? userReviewsCountField,
    bool? userAggregateRatingField,

    // Ad category
    bool? categoryIdField,
    bool? categoryTitleField,

    // Ad boosts
    bool? boostsTypeField,
    bool? boostsTimeoutField,
    bool? boostsEnabledField,
    bool? boostsCreatedAtField,

    // Ad images
    bool? imagesUriField,
  }) {
    // Fields
    final fields = <GraphQLField>[];

    // Ad
    if ((adIdField == true) || (allFields && adIdField != false)) {
      fields.add(GraphQLAdField.id);
    }
    if ((adTitleField == true) || (allFields && adTitleField != false)) {
      fields.add(GraphQLAdField.title);
    }
    if ((adPriceField == true) || (allFields && adPriceField != false)) {
      fields.add(GraphQLAdField.price);
    }
    if ((adLocationField == true) || (allFields && adLocationField != false)) {
      fields.add(GraphQLAdField.address);
    }
    if ((adDescriptionField == true) || (allFields && adDescriptionField != false)) {
      fields.add(GraphQLAdField.description);
    }
    if ((adStatusField == true) || (allFields && adStatusField != false)) {
      fields.add(GraphQLAdField.status);
    }
    if ((adTypeField == true) || (allFields && adTypeField != false)) {
      fields.add(GraphQLAdField.type);
    }
    if ((adFavoritesCountField == true) || (allFields && adFavoritesCountField != false)) {
      fields.add(GraphQLAdField.favoritesCount);
    }
    if ((adViewsField == true) || (allFields && adViewsField != false)) {
      fields.add(GraphQLAdField.views);
    }
    if ((adIsFavoritedField == true) || (allFields && adIsFavoritedField != false)) {
      fields.add(GraphQLAdField.isFavorited);
    }
    if ((adPublishedAtField == true) || (allFields && adPublishedAtField != false)) {
      fields.add(GraphQLAdField.publishedAt);
    }
    if ((adFormattedPublishedAtField == true) || (allFields && adFormattedPublishedAtField != false)) {
      fields.add(GraphQLAdField.formattedPublishedAt);
    }
    if ((adCreatedAtField == true) || (allFields && adCreatedAtField != false)) {
      fields.add(GraphQLAdField.createdAt);
    }
    if ((adFormattedCreatedAt == true) || (allFields && adFormattedCreatedAt != false)) {
      fields.add(GraphQLAdField.formattedCreatedAt);
    }

    // Ad user
    if ((userUsernameField == true) || (allFields && userUsernameField != false)) {
      fields.add(GraphQLAdUserField.username);
    }
    if ((userProfilePicField == true) || (allFields && userProfilePicField != false)) {
      fields.add(GraphQLAdUserField.profilePic);
    }
    if ((userReviewsCountField == true) || (allFields && userReviewsCountField != false)) {
      fields.add(GraphQLAdUserField.reviewsCount);
    }
    if ((userAggregateRatingField == true) || (allFields && userAggregateRatingField != false)) {
      fields.add(GraphQLAdUserField.aggregateRating);
    }

    // Ad category
    if ((categoryIdField == true) || (allFields && categoryIdField != false)) {
      fields.add(GraphQLAdCategoryField.id);
    }
    if ((categoryTitleField == true) || (allFields && categoryTitleField != false)) {
      fields.add(GraphQLAdCategoryField.title);
    }

    // Ad boosts
    if ((boostsTypeField == true) || (allFields && boostsTypeField != false)) {
      fields.add(GraphQLAdBoostField.type);
    }
    if ((boostsTimeoutField == true) || (allFields && boostsTimeoutField != false)) {
      fields.add(GraphQLAdBoostField.timeout);
    }
    if ((boostsEnabledField == true) || (allFields && boostsEnabledField != false)) {
      fields.add(GraphQLAdBoostField.enabled);
    }
    if ((boostsCreatedAtField == true) || (allFields && boostsCreatedAtField != false)) {
      fields.add(GraphQLAdBoostField.createdAt);
    }

    // Ad images
    if ((imagesUriField == true) || (allFields && imagesUriField != false)) {
      fields.add(GraphQLAdImageField.uri);
    }

    final selectedFields = GraphQLField.buildSelectionSet(
      fields: fields,
    );

    return '''
query fetchHomeAds {
  homeAds {
    $selectedFields
  }
}''';
  }
}
