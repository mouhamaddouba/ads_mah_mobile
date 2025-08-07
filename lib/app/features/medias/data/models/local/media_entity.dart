import 'package:hive/hive.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_type_id_constants.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/base_entity.dart';

part 'media_entity.g.dart';

@HiveType(
  typeId: AppHiveTypeIdConstants.mediaTypeId,
)
class MediaEntity extends BaseEntity {
  @HiveField(9)
  final String url;

  @HiveField(11)
  final String uniqueName;

  @HiveField(10)
  final String name;

  @HiveField(12)
  final int size;

  @HiveField(13)
  final String type;

  @HiveField(14)
  final bool isProtected;

  @HiveField(16)
  final bool isEncrypted;

  @HiveField(17)
  final bool isPublic;

  @HiveField(15)
  final String fullUrl;

  MediaEntity({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required super.deletedAt,
    required super.createdById,
    required super.updatedById,
    required super.deletedById,
    required super.isVisible,
    required super.displayOrder,
    required this.url,
    required this.uniqueName,
    required this.name,
    required this.size,
    required this.type,
    required this.isProtected,
    required this.isEncrypted,
    required this.isPublic,
    required this.fullUrl,
  });

  MediaEntity copyWith() => MediaEntity(
        id: id,
        createdAt: createdAt,
        updatedAt: updatedAt,
        deletedAt: deletedAt,
        createdById: createdById,
        updatedById: updatedById,
        deletedById: deletedById,
        isVisible: isVisible,
        displayOrder: displayOrder,
        url: url,
        name: name,
        uniqueName: uniqueName,
        size: size,
        type: type,
        isProtected: isProtected,
        isEncrypted: isEncrypted,
        isPublic: isPublic,
        fullUrl: fullUrl,
      );
}
