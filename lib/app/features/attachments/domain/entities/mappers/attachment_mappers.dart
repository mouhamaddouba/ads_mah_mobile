import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';

import '../../../data/models/remote/attachment_dto.dart';
import '../attachment.dart';

extension AttachmentDtoExtensions on AttachmentDto {
  Attachment get toDomain => Attachment(
        id: '',
        createdAt: DateTime.now(),
        updatedAt: null,
        deletedAt: null,
        createdById: '',
        updatedById: '',
        deletedById: '',
        isVisible: false,
        displayOrder: 0,
        attachmentId: attachmentId,
        mediaItem: mediaItem.toDomain,
        attachmentType: attachmentType,
      );
}

extension AttachmentExtensions on Attachment {
  AttachmentDto get toDto => AttachmentDto(
        attachmentId: attachmentId,
        mediaItem: mediaItem.toDto,
        attachmentType: attachmentType,
      );
}

extension ListAttachmentsDtoListExtensions on List<AttachmentDto> {
  List<Attachment> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}

extension ListAttachmentsListExtensions on List<Attachment> {
  List<AttachmentDto> get toDtoList => map(
        (item) => item.toDto,
      ).toList();
}
