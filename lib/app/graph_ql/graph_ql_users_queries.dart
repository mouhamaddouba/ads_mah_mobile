class GraphQLUserQueries {
  static String user({
    bool all = false,
    bool? id,
  }) {
    final variables = <String>[];
    final arguments = <String>[];

    if ((id == true) || (all == true && id != false)) {
      variables.add('\$id: Int!');
      arguments.add('id: \$id');
    }

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      query user($variableString) {
        user($argumentString) {
          connectedDevices {
            id
            sessionTitle
            additionalInfo
            isCurrent            
          }
        }
      }
    ''';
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