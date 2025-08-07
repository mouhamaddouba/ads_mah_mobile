import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';

enum AttachmentExtensionEnum {
  // Image
  jpg(
    extension: 'jpg',
    iconPath: AppAssets.image,
  ),
  jpeg(
    extension: 'jpeg',
    iconPath: AppAssets.image,
  ),
  png(
    extension: 'png',
    iconPath: AppAssets.image,
  ),
  gif(
    extension: 'gif',
    iconPath: AppAssets.image,
  ),

  // Video
  mp4(
    extension: 'mp4',
    iconPath: AppAssets.video,
  ),
  avi(
    extension: 'avi',
    iconPath: AppAssets.video,
  ),
  mov(
    extension: 'mov',
    iconPath: AppAssets.video,
  ),

  // Audio
  mp3(
    extension: 'mp3',
    iconPath: AppAssets.audio,
  ),
  wav(
    extension: 'wav',
    iconPath: AppAssets.audio,
  ),
  ogg(
    extension: 'ogg',
    iconPath: AppAssets.audio,
  ),

  // Document
  pdf(
    extension: 'pdf',
    iconPath: AppAssets.pdf,
  ),
  docx(
    extension: 'docx',
    iconPath: AppAssets.file,
  ),
  txt(
    extension: 'txt',
    iconPath: AppAssets.file,
  ),
  ;

  final String extension;
  final String iconPath;

  const AttachmentExtensionEnum({
    required this.extension,
    required this.iconPath,
  });

  static AttachmentExtensionEnum fromExtension(
    String extension,
  ) {
    return values.firstWhere(
      (element) => element.extension == extension,
    );
  }
}
