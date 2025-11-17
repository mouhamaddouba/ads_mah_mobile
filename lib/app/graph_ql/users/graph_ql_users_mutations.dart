class GraphQLUsersMutations {
  static String updateUser({
    bool all = false,
    bool? id,
    bool? username,
    bool? personalTitle,
    bool? firstName,
    bool? lastName,
    bool? dateOfBirth,
    bool? bio,
    bool? address,
    bool? isOnline,
    bool? mfaRequired,
  }) {
    final variables = <String>[];
    final arguments = <String>[];

    if ((id == true) || (all == true && id != false)) {
      variables.add('\$id: Int!');
      arguments.add('id: \$id');
    }
    if ((username == true) || (all == true && username != false)) {
      variables.add('\$username: String!');
      arguments.add('username: \$username');
    }
    if ((personalTitle == true) || (all == true && personalTitle != false)) {
      variables.add('\$personalTitle: String!');
      arguments.add('personalTitle: \$personalTitle');
    }
    if ((firstName == true) || (all == true && firstName != false)) {
      variables.add('\$firstName: String!');
      arguments.add('firstName: \$firstName');
    }
    if ((lastName == true) || (all == true && lastName != false)) {
      variables.add('\$lastName: String!');
      arguments.add('lastName: \$lastName');
    }
    if ((dateOfBirth == true) || (all == true && dateOfBirth != false)) {
      variables.add('\$dateOfBirth: String!');
      arguments.add('dateOfBirth: \$dateOfBirth');
    }
    if ((bio == true) || (all == true && bio != false)) {
      variables.add('\$bio: String!');
      arguments.add('bio: \$bio');
    }
    if ((address == true) || (all == true && address != false)) {
      variables.add('\$address: String!');
      arguments.add('address: \$address');
    }
    if ((isOnline == true) || (all == true && isOnline != false)) {
      variables.add('\$isOnline: Boolean!');
      arguments.add('isOnline: \$isOnline');
    }
    if ((mfaRequired == true) || (all == true && mfaRequired != false)) {
      variables.add('\$mfaRequired: Boolean!');
      arguments.add('mfaRequired: \$mfaRequired');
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

  static String updateProfilePic() {
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$id: Int!');
    arguments.add('id: \$id');

    variables.add('\$uploadedImage: Upload!');
    arguments.add('uploadedImage: \$uploadedImage');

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
}