class GraphQLComplaintsMutations {
  static String complaint({
    required bool isAdComplaint,
  }) {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$complainantId: Int!');
    arguments.add('complainantId: \$complainantId');

    arguments.add('targetType: ${isAdComplaint ? 'ad' : ''}');

    variables.add('\$reasonId: Int!');
    arguments.add('reasonId: \$reasonId');

    variables.add('\$text: String!');
    arguments.add('text: \$text');

    if (isAdComplaint) {
      variables.add('\$adId: Int');
      arguments.add('adId: \$adId');
    }

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      mutation complaint($variableString) {
        complaint($argumentString) {
          status
          message
        }
      }
    ''';
  }
}