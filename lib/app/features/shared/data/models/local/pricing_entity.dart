import 'package:ads_mah_mobile/app/features/shared/data/models/local/base_entity.dart';
import 'package:hive/hive.dart';

import '../../../../../core/local_db/hive/app_hive_type_id_constants.dart';

part 'pricing_entity.g.dart';

@HiveType(
  typeId: AppHiveTypeIdConstants.pricingTypeId,
)
class PricingEntity extends BaseEntity {
  @HiveField(9)
  final int price;

  @HiveField(10)
  final bool isFree;

  @HiveField(11)
  final bool availableWithParent;

  PricingEntity({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required super.deletedAt,
    required super.createdById,
    required super.updatedById,
    required super.deletedById,
    required super.isVisible,
    required super.displayOrder,
    required this.price,
    required this.isFree,
    required this.availableWithParent,
  });
}
