class GraphQLCategoriesQueries {
  static String categories({
    bool all = false,
    bool? categoryParentId,
  }) {
    final variables = <String>[];
    final arguments = <String>[];

    if ((categoryParentId == true) || (all == true && categoryParentId != false)) {
      variables.add('\$categoryParentId: Int!');
      arguments.add('categoryParentId: \$categoryParentId');
    }

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      query categories($variableString) {
        categories($argumentString) {
          id
          title
          hierarchyRank
          descendantCategories {
            id
            title
            hierarchyRank
            categorySpecs {
              id
              title
              adTypes
              valueType
              valueList
              valueConstraints
              measurementUnit
              isRequired
            }
          }
        }
      }
    ''';
  }
}