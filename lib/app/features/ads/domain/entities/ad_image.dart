import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/core/utils/app_json_utils.dart';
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
      uri: AppJsonUtils.mediaUrl(
        json['uri'],
        prefix: '${AppUrls.serverUrl}/images/640x320/',
      ),
    );
  }

  @override
  String toString() {
    return 'AdImage($uri ${file})';
  }
}