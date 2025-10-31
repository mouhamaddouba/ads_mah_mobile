class GraphQLUserQueries {
  static String user({
    required int id,
    bool fullData = false,
    bool address = false,
    bool bio = false,
    bool createdAt = false,
    bool dateOfBirth = false,
    bool deletedAt = false,
    bool email = false,
    bool emailVerifiedAt = false,
    bool firstName = false,
    bool isOnline = false,
    bool lastName = false,
    bool lastSeenAt = false,
    bool mfaRequired = false,
    bool personalTitle = false,
    bool profilePic = false,
    bool pwdUpdatedAt = false,
    bool unreadMessagesCount = false,
    bool updatedAt = false,
    bool username = false,
  }) {
    final selectedData = <String>[];

    if (fullData || address) {
      selectedData.add(
        'address',
      );
    }
    if (fullData || bio) {
      selectedData.add(
        'bio',
      );
    }
    if (fullData || createdAt) {
      selectedData.add(
        'createdAt',
      );
    }
    if (fullData || dateOfBirth) {
      selectedData.add(
        'dateOfBirth',
      );
    }
    if (fullData || deletedAt) {
      selectedData.add(
        'deletedAt',
      );
    }
    if (fullData || email) {
      selectedData.add(
        'email',
      );
    }
    if (fullData || emailVerifiedAt) {
      selectedData.add(
        'emailVerifiedAt',
      );
    }
    if (fullData || firstName) {
      selectedData.add(
        'firstName',
      );
    }
    if (fullData || isOnline) {
      selectedData.add(
        'isOnline',
      );
    }
    if (fullData || lastName) {
      selectedData.add(
        'lastName',
      );
    }
    if (fullData || lastSeenAt) {
      selectedData.add(
        'lastSeenAt',
      );
    }
    if (fullData || mfaRequired) {
      selectedData.add(
        'mfaRequired',
      );
    }
    if (fullData || personalTitle) {
      selectedData.add(
        'personalTitle',
      );
    }
    if (fullData || profilePic) {
      selectedData.add(
        'profilePic',
      );
    }
    if (fullData || pwdUpdatedAt) {
      selectedData.add(
        'pwdUpdatedAt',
      );
    }
    if (fullData || unreadMessagesCount) {
      selectedData.add(
        'unreadMessagesCount',
      );
    }
    if (fullData || updatedAt) {
      selectedData.add(
        'updatedAt',
      );
    }
    if (fullData || username) {
      selectedData.add(
        'username',
      );
    }

    final selectedDataString = selectedData.isEmpty ? 'id' : selectedData;

    return '''
      query user(\$id: Int!) {
        user(id: \$id) {
          $selectedDataString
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