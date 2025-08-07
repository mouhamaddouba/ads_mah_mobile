import 'package:hive/hive.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_type_id_constants.dart';

part 'base_entity.g.dart';

@HiveType(
  typeId: AppHiveTypeIdConstants.baseTypeId,
)
class BaseEntity extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  DateTime createdAt;

  @HiveField(2)
  DateTime? updatedAt;

  @HiveField(3)
  DateTime? deletedAt;

  @HiveField(4)
  String? createdById;

  @HiveField(5)
  String? updatedById;

  @HiveField(6)
  String? deletedById;

  @HiveField(7)
  bool isVisible;

  @HiveField(8)
  int displayOrder;

  BaseEntity({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.createdById,
    required this.updatedById,
    required this.deletedById,
    required this.isVisible,
    required this.displayOrder,
  });
}
