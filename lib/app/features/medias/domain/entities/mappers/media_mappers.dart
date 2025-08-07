import '../../../data/models/local/media_entity.dart';
import '../../../data/models/remote/media_dto.dart';
import '../media.dart';

extension MediaEntityExtensions on MediaEntity {
  Media get toDomain => Media(
        id: id,
        url: url,
        uniqueName: uniqueName,
        name: name,
        size: size,
        type: type,
        isProtected: isProtected,
        isEncrypted: isEncrypted,
        isPublic: isPublic,
        fullUrl: fullUrl,
        createdAt: createdAt,
        updatedAt: updatedAt,
        deletedAt: deletedAt,
        createdById: createdById,
        updatedById: updatedById,
        deletedById: deletedById,
        isVisible: isVisible,
        displayOrder: displayOrder,
      );
}

extension MediaExtensions on Media {
  MediaEntity get toEntity => MediaEntity(
        id: id,
        url: url,
        uniqueName: uniqueName,
        name: name,
        size: size,
        type: type,
        isProtected: isProtected,
        isEncrypted: isEncrypted,
        isPublic: isPublic,
        fullUrl: fullUrl,
        createdAt: createdAt,
        updatedAt: updatedAt,
        deletedAt: deletedAt,
        createdById: createdById,
        updatedById: updatedById,
        deletedById: deletedById,
        isVisible: isVisible,
        displayOrder: displayOrder,
      );

  MediaDto get toDto => MediaDto(
        id: id,
        url: url,
        uniqueName: uniqueName,
        name: name,
        size: size,
        type: type,
        isProtected: isProtected,
        isEncrypted: isEncrypted,
        isPublic: isPublic,
        fullUrl: fullUrl,
      );
}

extension MediaDtoExtensions on MediaDto {
  Media get toDomain => Media(
        id: id,
        url: url,
        uniqueName: uniqueName,
        name: name,
        size: size,
        type: type,
        isProtected: isProtected,
        isEncrypted: isEncrypted,
        isPublic: isPublic,
        fullUrl: fullUrl,
        createdAt: DateTime.now().toUtc(),
        updatedAt: null,
        deletedAt: null,
        createdById: '',
        updatedById: '',
        deletedById: '',
        isVisible: true,
        displayOrder: 0,
      );
}

extension MediaDtoListExtensions on List<MediaDto> {
  List<Media> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}

extension MediaEntityListExtensions on List<MediaEntity> {
  List<Media> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}

extension MediaListExtensions on List<Media> {
  List<MediaDto> get toDtoList => map(
        (element) => element.toDto,
      ).toList();
}
