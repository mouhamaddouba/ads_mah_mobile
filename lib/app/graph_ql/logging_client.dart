import 'package:http/http.dart' as http;

class LoggingClient extends http.BaseClient {
  final http.Client _inner = http.Client();

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    print('>>> GRAPHQL REQUEST:');
    print('URL: ${request.url}');
    print('HEADERS: ${request.headers}');

    if (request is http.MultipartRequest) {
      print('MULTIPART FIELDS:');
      request.fields.forEach((k, v) => print('$k = $v'));

      print('FILES:');
      for (final file in request.files) {
        print('${file.field} (${file.filename})');
      }
    }

    return _inner.send(request);
  }
}