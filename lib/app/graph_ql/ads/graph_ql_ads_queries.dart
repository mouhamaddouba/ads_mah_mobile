import '../graph_ql_field.dart';
import 'fields/graph_ql_ads_ad_field.dart';
import 'fields/graph_ql_ads_boosts_field.dart';
import 'fields/graph_ql_ads_category_field.dart';
import 'fields/graph_ql_ads_images_field.dart';
import 'fields/graph_ql_ads_user_field.dart';

class GraphQLAdsQueries {
  static String ads({
    bool allFields = false,
    // Fields
    bool? adIdField,
    bool? adTitleField,
    bool? adPriceField,
    bool? adLocationField,
    bool? adStatusField,
    bool? adIsFavoritedField,
    bool? adFormattedPublishedAtField,
    bool? userUsernameField,
    bool? userProfilePicField,
    bool? categoryIdField,
    bool? categoryTitleField,
    bool? boostsTypeField,
    bool? imagesUriField,
  }) {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add(
      '\$categoryId: Int!',
    );
    arguments.add(
      'categoryId: \$categoryId',
    );
    variables.add(
      '\$status: String!',
    );
    arguments.add(
      'status: \$status',
    );

    final variableString = variables.join(
      ', ',
    );
    final argumentString = arguments.join(
      ', ',
    );

    // Fields
    final fields = <GraphQLField>[];

    if ((adIdField == true) || (allFields == true && adIdField != false)) {
      fields.add(
        GraphQLAdsAdField.id,
      );
    }
    if ((adTitleField == true) || (allFields == true && adTitleField != false)) {
      fields.add(
        GraphQLAdsAdField.title,
      );
    }
    if ((adPriceField == true) || (allFields == true && adPriceField != false)) {
      fields.add(
        GraphQLAdsAdField.price,
      );
    }
    if ((adLocationField == true) || (allFields == true && adLocationField != false)) {
      fields.add(
        GraphQLAdsAdField.location,
      );
    }
    if ((adStatusField == true) || (allFields == true && adStatusField != false)) {
      fields.add(
        GraphQLAdsAdField.status,
      );
    }
    if ((adIsFavoritedField == true) || (allFields == true && adIsFavoritedField != false)) {
      fields.add(
        GraphQLAdsAdField.isFavorited,
      );
    }
    if ((adFormattedPublishedAtField == true) ||
        (allFields == true && adFormattedPublishedAtField != false)) {
      fields.add(
        GraphQLAdsAdField.formattedPublishedAt,
      );
    }

    if ((userUsernameField == true) || (allFields == true && userUsernameField != false)) {
      fields.add(
        GraphQLAdsUserField.username,
      );
    }
    if ((userProfilePicField == true) || (allFields == true && userProfilePicField != false)) {
      fields.add(
        GraphQLAdsUserField.profilePic,
      );
    }

    if ((categoryIdField == true) || (allFields == true && categoryIdField != false)) {
      fields.add(
        GraphQLAdsCategoryField.id,
      );
    }
    if ((categoryTitleField == true) || (allFields == true && categoryTitleField != false)) {
      fields.add(
        GraphQLAdsCategoryField.title,
      );
    }

    if ((boostsTypeField == true) || (allFields == true && boostsTypeField != false)) {
      fields.add(
        GraphQLAdsBoostsField.type,
      );
    }

    if ((imagesUriField == true) || (allFields == true && imagesUriField != false)) {
      fields.add(
        GraphQLAdsImagesField.uri,
      );
    }

    final selectedFields = GraphQLField.buildSelectionSet(
      fields: fields,
    );

    return '''query ads($variableString) {
  ads($argumentString) {
$selectedFields
  }
}''';
  }
}