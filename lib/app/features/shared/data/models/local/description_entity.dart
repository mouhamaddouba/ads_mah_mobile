import 'package:ads_mah_mobile/app/features/shared/data/models/local/base_entity.dart';
import 'package:hive/hive.dart';

import '../../../../../core/local_db/hive/app_hive_type_id_constants.dart';

part 'description_entity.g.dart';

@HiveType(
  typeId: AppHiveTypeIdConstants.descriptionTypeId,
)
class DescriptionEntity extends BaseEntity {
  @HiveField(9)
  final String? brief;

  @HiveField(10)
  final String? full;

  DescriptionEntity({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required super.deletedAt,
    required super.createdById,
    required super.updatedById,
    required super.deletedById,
    required super.isVisible,
    required super.displayOrder,
    required this.brief,
    required this.full,
  });
}
