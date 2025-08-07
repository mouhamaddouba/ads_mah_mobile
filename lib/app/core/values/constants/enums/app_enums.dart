import 'package:collection/collection.dart';

enum AppFileTypeEnum {
  image,
  video,
  audio,
  file;

  factory AppFileTypeEnum.from(String name) =>
      AppFileTypeEnum.values.firstWhereOrNull(
        (element) => element.name == name,
      ) ??
      file;
}

enum AppAttachmentTypeEnum {
  photo,
  recordAudio,
  video,
  file,
  gallery,
  pickAudio,
}

enum AppFileOperationEnum {
  add,
  delete,
  edit,
}
