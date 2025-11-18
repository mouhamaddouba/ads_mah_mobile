import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdRelevantAdCategoryField extends GraphQLField {
  const GraphQLAdRelevantAdCategoryField({
    required super.name,
    super.path = const [
      'relevantAds',
      'category',
    ],
  });

  static const id = GraphQLAdRelevantAdCategoryField(
    name: 'id',
  );
  static const title = GraphQLAdRelevantAdCategoryField(
    name: 'title',
  );
}