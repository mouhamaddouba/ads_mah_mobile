import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/@base/interfaces/has_subject_id_entity.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

import 'base_repository.dart';

abstract class ItemWithSubjectRepository<TEntity extends HasSubjectIdEntity> extends BaseRepository<TEntity> {
  Future<Either<Failure, DataState<Unit>>> deleteBySubjectIdWithRelatedMedias({
    required String subjectId,
  });

  Future<Either<Failure, DataState<Unit>>> deleteByIds({
    required List<String> ids,
  });

  Future<List<Media>?> getRelatedImagesMedias({
    required String subjectId,
  });
}
