import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

final class GraphQLUtils {
  const GraphQLUtils._();

  static Future<http.MultipartFile> xFileToMultipartFile({
    required XFile xFile,
    String? requestVariableName,
  }) async {
    // USING GRAPHQL

    final multipartFile = http.MultipartFile.fromPath(
      requestVariableName ?? '',
      xFile.path,
    );

    // USING API CALLER

    // final multipartFile = MultipartFile.fromFile(
    //   xFile.path,
    //   filename: xFile.name,
    // );

    return multipartFile;
  }
}