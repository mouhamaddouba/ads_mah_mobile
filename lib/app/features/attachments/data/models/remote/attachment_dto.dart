import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';

class AttachmentDto {
  final String attachmentId;
  final MediaDto mediaItem;
  final String attachmentType;

  AttachmentDto({
    required this.attachmentId,
    required this.mediaItem,
    required this.attachmentType,
  });

  factory AttachmentDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return AttachmentDto(
      attachmentId: json['attachmentId'],
      mediaItem: MediaDto.fromJson(
        json['mediaItem'],
      ),
      attachmentType: json['attachmentType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'attachmentId': attachmentId,
      'mediaItem': mediaItem.toJson(),
      'attachmentType': attachmentType,
    };
  }
}
