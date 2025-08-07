import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/@base/domain/repositories/base_repository.dart';

import '../../data/models/local/media_entity.dart';
import '../entities/media.dart';

abstract class MediasRepository extends BaseRepository<MediaEntity> {
  Future<Either<Failure, DataState<Unit>>> deleteWithRelatedFile({
    required List<Media?> medias,
  });

  Future<Either<Failure, DataState<Media>>> upload({
    required FormData data,
  });
}
