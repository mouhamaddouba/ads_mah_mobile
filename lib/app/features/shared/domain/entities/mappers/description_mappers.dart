import 'package:uuid/uuid.dart';

import '../../../data/models/local/description_entity.dart';
import '../../../data/models/remote/description_dto.dart';
import '../description.dart';

extension DescriptionEntityExtensions on DescriptionEntity {
  Description get toDomain => Description(
        brief: brief,
        full: full,
        id: id,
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

extension DescriptionExtensions on Description {
  DescriptionEntity get toEntity => DescriptionEntity(
        brief: brief,
        full: full,
        id: id,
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

extension DescriptionResponseDtoExtensions on DescriptionDto {
  Description get toDomain => Description(
        brief: brief,
        full: full,
        id: const Uuid().v4(),
        createdAt: DateTime.now().toUtc(),
        updatedAt: null,
        deletedAt: null,
        createdById: null,
        updatedById: null,
        deletedById: null,
        isVisible: true,
        displayOrder: 0,
      );
}
