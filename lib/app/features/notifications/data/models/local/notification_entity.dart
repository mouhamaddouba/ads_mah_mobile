import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_type_id_constants.dart';
import 'package:ads_mah_mobile/app/features/@base/interfaces/has_media.dart';
import 'package:ads_mah_mobile/app/features/medias/data/models/local/media_entity.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/base_entity.dart';
import 'package:hive/hive.dart';

part 'notification_entity.g.dart';

@HiveType(
  typeId: AppHiveTypeIdConstants.notificationTypeId,
)
class NotificationEntity extends BaseEntity implements HasMediaEntity<MediaEntity?>, HasImageMediaEntity<MediaEntity?> {
  @HiveField(9)
  final String title;

  @HiveField(10)
  final List<String> topics;

  @HiveField(11)
  final String content;

  @HiveField(12)
  final String type;

  @HiveField(13)
  final MediaEntity? image;

  NotificationEntity({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required super.deletedAt,
    required super.createdById,
    required super.updatedById,
    required super.deletedById,
    required super.isVisible,
    required super.displayOrder,
    required this.title,
    required this.topics,
    required this.content,
    required this.type,
    required this.image,
  });

  @override
  List<MediaEntity?> get medias => [
        image,
      ];

  @override
  List<MediaEntity?> get images => [
        image,
      ];
}
