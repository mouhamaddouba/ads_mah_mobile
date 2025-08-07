import 'attachment_extension_enum.dart';

enum AttachmentTypeEnum {
  image(
    key: 'Image',
    extensions: [
      AttachmentExtensionEnum.jpg,
      AttachmentExtensionEnum.jpeg,
      AttachmentExtensionEnum.jpg,
      AttachmentExtensionEnum.png,
      AttachmentExtensionEnum.gif,
    ],
  ),
  video(
    key: 'Video',
    extensions: [
      AttachmentExtensionEnum.mp4,
      AttachmentExtensionEnum.avi,
      AttachmentExtensionEnum.mov,
    ],
  ),
  audio(
    key: 'Audio',
    extensions: [
      AttachmentExtensionEnum.mp3,
      AttachmentExtensionEnum.wav,
      AttachmentExtensionEnum.ogg,
    ],
  ),
  document(
    key: 'Document',
    extensions: [
      AttachmentExtensionEnum.pdf,
      AttachmentExtensionEnum.docx,
      AttachmentExtensionEnum.txt,
    ],
  ),
  unknown(
    key: 'Unknown',
    extensions: [],
  ),
  ;

  final List<AttachmentExtensionEnum> extensions;
  final String key;

  const AttachmentTypeEnum({
    required this.extensions,
    required this.key,
  });

  static AttachmentTypeEnum fromType(
    AttachmentExtensionEnum type,
  ) {
    return values.firstWhere(
      (element) => element.extensions.contains(
        type,
      ),
      orElse: () => AttachmentTypeEnum.unknown,
    );
  }
}
