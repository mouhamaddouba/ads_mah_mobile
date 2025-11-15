import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdsImagesField extends GraphQLField {
  const GraphQLAdsImagesField({
    required super.name,
    super.path = const [
      'images',
    ],
  });

  static const uri = GraphQLAdsImagesField(
    name: 'uri',
  );
}