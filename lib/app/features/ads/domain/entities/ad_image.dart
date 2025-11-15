import 'package:image_picker/image_picker.dart';

class AdImage {
  final XFile? file;
  final String? uri;

  const AdImage({
    this.file,
    this.uri,
  });

  factory AdImage.fromJson(
    Map<String, dynamic> json,
  ) {
    return AdImage(
      uri: json['uri'],
    );
  }
}