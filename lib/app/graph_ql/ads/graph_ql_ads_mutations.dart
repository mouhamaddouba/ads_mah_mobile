class GraphQLAdsMutations {
  static String createAd({
    bool all = false,
    bool? userId,
    bool? categoryId,
    bool? categorySpecs,
    bool? type,
    bool? price,
    bool? title,
    bool? status,
    bool? description,
    bool? address,
    bool? images,
  }) {
    final variables = <String>[];
    final arguments = <String>[];

    if ((userId == true) || (all == true && userId != false)) {
      variables.add('\$userId: Int!');
      arguments.add('userId: \$userId');
    }
    if ((categoryId == true) || (all == true && categoryId != false)) {
      variables.add('\$categoryId: Int!');
      arguments.add('categoryId: \$categoryId');
    }
    if ((categorySpecs == true) || (all == true && categorySpecs != false)) {
      variables.add('\$categorySpecs: [String!]');
      arguments.add('categorySpecs: \$categorySpecs');
    }
    if ((type == true) || (all == true && type != false)) {
      variables.add('\$type: String!');
      arguments.add('type: \$type');
    }
    if ((price == true) || (all == true && price != false)) {
      variables.add('\$price: String!');
      arguments.add('price: \$price');
    }
    if ((title == true) || (all == true && title != false)) {
      variables.add('\$title: String!');
      arguments.add('title: \$title');
    }
    if ((status == true) || (all == true && status != false)) {
      variables.add('\$status: String!');
      arguments.add('status: \$status');
    }
    if ((description == true) || (all == true && description != false)) {
      variables.add('\$description: String!');
      arguments.add('description: \$description');
    }
    if ((address == true) || (all == true && address != false)) {
      variables.add('\$address: String!');
      arguments.add('address: \$address');
    }
    if ((images == true) || (all == true && images != false)) {
      variables.add('\$images: [Upload!]!');
      arguments.add('images: \$images');
    }

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      mutation createAd($variableString) {
        createAd($argumentString) {
          status
          message
        }
      }
    ''';
  }

  static String toggleAdAsFavorite() {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$userId: Int!');
    arguments.add('userId: \$userId');

    variables.add('\$adId: Int!');
    arguments.add('adId: \$adId');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      mutation toggleAdAsFavorite($variableString) {
        toggleAdAsFavorite($argumentString) {
          status
          message
        }
      }
    ''';
  }

  static String updateAdStatus() {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$id: Int!');
    arguments.add('id: \$id');

    variables.add('\$status: String!');
    arguments.add('status: \$status');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      mutation updateAdStatus($variableString) {
        updateAdStatus($argumentString) {
          status
          message
        }
      }
    ''';
  }

  static String deleteAd() {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$id: Int!');
    arguments.add('id: \$id');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      mutation deleteAd($variableString) {
        deleteAd($argumentString) {
          status
          message
        }
      }
    ''';
  }

  static String updateAdViews() {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$id: Int!');
    arguments.add('id: \$id');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      mutation updateAdViews($variableString) {
        updateAdViews($argumentString) {
          status
          message
        }
      }
    ''';
  }

  static String createAdBoost() {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add('\$adId: Int!');
    arguments.add('adId: \$adId');

    variables.add('\$type: String!');
    arguments.add('type: \$type');

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    return '''
      mutation createAdBoost($variableString) {
        createAdBoost($argumentString) {
          status
          message
        }
      }
    ''';
  }
}
