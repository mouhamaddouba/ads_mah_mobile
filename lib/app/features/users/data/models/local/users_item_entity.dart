import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_type_id_constants.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/base_entity.dart';
import 'package:hive/hive.dart';

part 'users_item_entity.g.dart';

@HiveType(
  typeId: AppHiveTypeIdConstants.usersItemTypeId,
)
class UsersItemEntity extends BaseEntity {
  @HiveField(9)
  final String nickName;

  @HiveField(10)
  final String email;

  @HiveField(11)
  final String phoneNumber;

  UsersItemEntity({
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
  });
}
