import 'package:http/http.dart';
import 'package:image_picker/image_picker.dart';

final class GraphQLUtils {
  const GraphQLUtils._();

  static Future<MultipartFile> xFileToMultipartFile({
    required XFile xFile,
  }) async {
    final multipartFile = MultipartFile.fromBytes(
      'uploadedImage',
      await xFile.readAsBytes(),
      filename: xFile.name,
    );

    return multipartFile;
  }
}