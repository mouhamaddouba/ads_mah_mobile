// class GraphQLUsersMutations {
//   static String buildUpdateUserMutation({
//     bool withId = true,
//     bool withUsername = true,
//     bool withPersonalTitle = true,
//     bool withFirstName = true,
//     bool withLastName = true,
//     bool withDateOfBirth = true,
//     bool withBio = true,
//   }) {
//     final variableList = <String>[];
//     final argumentList = <String>[];
//
//     if (withId) {
//       variableList.add(r'$id: Int!');
//       argumentList.add('id: $id');
//     }
//     if (withUsername) {
//       variableList.add(r'$username: String!');
//       argumentList.add('username: $username');
//     }
//     if (withPersonalTitle) {
//       variableList.add(r'$personalTitle: String!');
//       argumentList.add('personalTitle: $personalTitle');
//     }
//     if (withFirstName) {
//       variableList.add(r'$firstName: String!');
//       argumentList.add('firstName: $firstName');
//     }
//     if (withLastName) {
//       variableList.add(r'$lastName: String!');
//       argumentList.add('lastName: $lastName');
//     }
//     if (withDateOfBirth) {
//       variableList.add(r'$dateOfBirth: String!');
//       argumentList.add('dateOfBirth: $dateOfBirth');
//     }
//     if (withBio) {
//       variableList.add(r'$bio: String!');
//       argumentList.add('bio: $bio');
//     }
//
//     final variableString = variableList.join(', ');
//     final argumentString = argumentList.join(', ');
//
//     return '''
//       mutation updateUserSettings($variableString) {
//         updateUser($argumentString) {
//           status
//           message
//         }
//       }
//     ''';
//   }
// }