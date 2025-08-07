import 'package:ads_mah_mobile/app/features/@base/interfaces/has_media.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/base_domain.dart';

class Attachment extends BaseDomain implements HasMedia<Media> {
  final String attachmentId;
  final Media mediaItem;
  final String attachmentType;

  Attachment({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required super.deletedAt,
    required super.createdById,
    required super.updatedById,
    required super.deletedById,
    required super.isVisible,
    required super.displayOrder,
    required this.attachmentId,
    required this.mediaItem,
    required this.attachmentType,
  });

  factory Attachment.defaultObj() => Attachment(
        id: '',
        createdAt: DateTime.now(),
        updatedAt: null,
        deletedAt: null,
        createdById: null,
        updatedById: null,
        deletedById: null,
        isVisible: true,
        displayOrder: 0,
        attachmentId: '',
        mediaItem: Media.defaultObj(),
        attachmentType: '',
      );

  Attachment copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    String? createdById,
    String? updatedById,
    String? deletedById,
    bool? isVisible,
    int? displayOrder,
    String? attachmentId,
    Media? mediaItem,
    String? attachmentType,
  }) =>
      Attachment(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
        createdById: createdById ?? this.createdById,
        updatedById: updatedById ?? this.updatedById,
        deletedById: deletedById ?? this.deletedById,
        isVisible: isVisible ?? this.isVisible,
        displayOrder: displayOrder ?? this.displayOrder,
        attachmentId: attachmentId ?? this.attachmentId,
        mediaItem: mediaItem ?? this.mediaItem,
        attachmentType: attachmentType ?? this.attachmentType,
      );

  @override
  List<Media> get medias => [
        mediaItem,
      ];
}
