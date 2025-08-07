import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_type_id_constants.dart';
import 'package:ads_mah_mobile/app/features/@base/interfaces/has_media.dart';
import 'package:ads_mah_mobile/app/features/medias/data/models/local/media_entity.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/base_entity.dart';
import 'package:hive/hive.dart';

part 'user_entity.g.dart';

@HiveType(
  typeId: AppHiveTypeIdConstants.userTypeId,
)
class UserEntity extends BaseEntity implements HasMediaEntity<MediaEntity?>, HasImageMediaEntity<MediaEntity?> {
  @HiveField(9)
  final String nickName;

  @HiveField(10)
  final String email;

  @HiveField(11)
  final String phoneNumber;

  @HiveField(12)
  final MediaEntity? image;

  @HiveField(13)
  final String? info;

  UserEntity({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required super.deletedAt,
    required super.createdById,
    required super.updatedById,
    required super.deletedById,
    required super.isVisible,
    required super.displayOrder,
    required this.nickName,
    required this.email,
    required this.phoneNumber,
    required this.image,
    required this.info,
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
