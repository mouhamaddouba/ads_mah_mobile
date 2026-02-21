class GraphQLUsersMutations {
  static String updateUser({
    bool allParameters = false,
    // Parameters
    bool? usernameParameter,
    bool? personalTitleParameter,
    bool? firstNameParameter,
    bool? lastNameParameter,
    bool? dateOfBirthParameter,
    bool? bioParameter,
    bool? isOnlineParameter,
    bool? mfaRequiredParameter,
    bool? governorateIdParameter,
    bool? cityIdParameter,
    bool? areaIdParameter,
  }) {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$id: Int!');
    arguments.add('id: \$id');

    if ((usernameParameter == true) || (allParameters == true && usernameParameter != false)) {
      variables.add('\$username: String!');
      arguments.add('username: \$username');
    }
    if ((personalTitleParameter == true) || (allParameters == true && personalTitleParameter != false)) {
      variables.add('\$personalTitle: String!');
      arguments.add('personalTitle: \$personalTitle');
    }
    if ((firstNameParameter == true) || (allParameters == true && firstNameParameter != false)) {
      variables.add('\$firstName: String!');
      arguments.add('firstName: \$firstName');
    }
    if ((lastNameParameter == true) || (allParameters == true && lastNameParameter != false)) {
      variables.add('\$lastName: String!');
      arguments.add('lastName: \$lastName');
    }
    if ((dateOfBirthParameter == true) || (allParameters == true && dateOfBirthParameter != false)) {
      variables.add('\$dateOfBirth: String!');
      arguments.add('dateOfBirth: \$dateOfBirth');
    }
    if ((bioParameter == true) || (allParameters == true && bioParameter != false)) {
      variables.add('\$bio: String!');
      arguments.add('bio: \$bio');
    }
    if ((isOnlineParameter == true) || (allParameters == true && isOnlineParameter != false)) {
      variables.add('\$isOnline: Boolean!');
      arguments.add('isOnline: \$isOnline');
    }
    if ((mfaRequiredParameter == true) || (allParameters == true && mfaRequiredParameter != false)) {
      variables.add('\$mfaRequired: Boolean!');
      arguments.add('mfaRequired: \$mfaRequired');
    }
    if ((governorateIdParameter == true) || (allParameters == true && governorateIdParameter != false)) {
      variables.add('\$governorateId: Int!');
      arguments.add('governorateId: \$governorateId');
    }
    if ((cityIdParameter == true) || (allParameters == true && cityIdParameter != false)) {
      variables.add('\$cityId: Int!');
      arguments.add('cityId: \$cityId');
    }
    if ((areaIdParameter == true) || (allParameters == true && areaIdParameter != false)) {
      variables.add('\$areaId: Int!');
      arguments.add('areaId: \$areaId');
    }

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      mutation updateUser($variableString) {
        updateUser($argumentString) {
          status
          message
        }
      }
    ''';
  }

  static String updateUserEmail({
    bool all = false,
    bool? id,
    bool? email,
    bool? newEmail,
  }) {
    final variables = <String>[];
    final arguments = <String>[];

    if ((id == true) || (all == true && id != false)) {
      variables.add('\$id: Int!');
      arguments.add('id: \$id');
    }
    if ((email == true) || (all == true && email != false)) {
      variables.add('\$email: String!');
      arguments.add('email: \$email');
    }
    if ((newEmail == true) || (all == true && newEmail != false)) {
      variables.add('\$newEmail: String!');
      arguments.add('newEmail: \$newEmail');
    }

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      mutation updateUserEmail($variableString) {
        updateUserEmail($argumentString) {
          status
          message
        }
      }
    ''';
  }

  static String updateProfilePic({
    required int userId,
  }) {
    final variables = <String>[];
    final arguments = <String>[];

    // variables.add('\$id: Int!');
    // arguments.add('id: \$id');

    variables.add('\$file: Upload!');
    arguments.add('uploadedImage: \$file');

    arguments.add('id: $userId');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      mutation updateProfilePic($variableString) {
        updateProfilePic($argumentString) {
          status
          message
        }
      }
    ''';
  }

  static String deleteProfilePic() {
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$id: Int!');
    arguments.add('id: \$id');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      mutation deleteProfilePic($variableString) {
        deleteProfilePic($argumentString) {
          status
          message
        }
      }
    ''';
  }

  static String deleteUser({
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
      mutation deleteUser($variableString) {
        deleteUser($argumentString) {
          status
          message
        }
      }
    ''';
  }

  static String updateUserPassword({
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
      mutation updateUserPassword($variableString) {
        updateUserPassword($argumentString) {
          status
          message
        }
      }
    ''';
  }

  static String deleteConnectedDevice({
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
      mutation deleteConnectedDevice($variableString) {
        deleteConnectedDevice($argumentString) {
          status
          message
        }
      }
    ''';
  }

  static String toggleFollowUser() {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$followerId: Int!');
    arguments.add('followerId: \$followerId');

    variables.add('\$followeeId: Int!');
    arguments.add('followeeId: \$followeeId');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      mutation toggleFollowUser($variableString) {
        toggleFollowUser($argumentString) {
          status
          message
        }
      }
    ''';
  }

  static String updateLastSeenStatus() {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$id: Int!');
    arguments.add('id: \$id');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      mutation updateLastSeenStatus($variableString) {
        updateLastSeenStatus($argumentString) {
          status
          message
        }
      }
    ''';
  }
}
