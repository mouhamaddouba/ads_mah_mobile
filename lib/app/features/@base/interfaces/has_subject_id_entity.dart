import 'package:ads_mah_mobile/app/features/shared/data/models/local/base_entity.dart';

abstract class HasSubjectIdEntity extends BaseEntity {
  HasSubjectIdEntity({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required super.deletedAt,
    required super.createdById,
    required super.updatedById,
    required super.deletedById,
    required super.isVisible,
    required super.displayOrder,
  });

  String getSubjectId();
}
