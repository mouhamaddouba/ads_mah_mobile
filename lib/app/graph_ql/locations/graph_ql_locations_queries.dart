class GraphQLLocationsQueries {
  static String fetchGovernorates() {
    return '''
        query fetchGovernorates {
            governorates(enabled: true) {
                id
                name
                cities {
                    id
                    name
                    areas {
                        id
                        name
                    }
                }
            }
        }
    ''';
  }
}
