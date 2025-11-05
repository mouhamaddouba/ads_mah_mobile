class GraphQLCategoriesQueries {
  static String categories({
    bool all = false,
    bool? parentCategoryId,
  }) {
    final variables = <String>[];
    final arguments = <String>[];

    if ((parentCategoryId == true) || (all == true && parentCategoryId != false)) {
      variables.add('\$parentCategoryId: Int');
      arguments.add('parentCategoryId: \$parentCategoryId');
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