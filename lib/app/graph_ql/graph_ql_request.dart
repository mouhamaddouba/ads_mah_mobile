final class GraphQLRequest {
  final String? subUrl;
  final String operationName;
  final String query;
  final Map<String, dynamic>? headers;
  final Map<String, String>? variables;

  const GraphQLRequest({
    this.subUrl,
    required this.operationName,
    required this.query,
    this.headers,
    this.variables,
  });
}