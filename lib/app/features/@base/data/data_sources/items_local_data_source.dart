import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/local_db/app_local_data_source.dart';
import 'package:ads_mah_mobile/app/core/local_db/app_local_data_source_impl.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_file_utils.dart';
import 'package:ads_mah_mobile/app/features/@base/interfaces/has_subject_id_entity.dart';
import 'package:ads_mah_mobile/app/features/medias/core/utils/medias_utils.dart';
import 'package:ads_mah_mobile/app/features/medias/data/models/local/media_entity.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/base_entity.dart';

import '../../interfaces/has_media.dart';

abstract class ItemLocalDataSource<TEntity extends BaseEntity> extends AppLocalDataSource<TEntity> {
  Future<void> deleteByIdsWithRelatedMedias({
    required List<String> ids,
  });

  Future<List<MediaEntity>> getRelatedImagesMedias({
    required String subjectId,
  });

  Future<List<TEntity>> getItemsBySubjectId({
    required String subjectId,
  });
}

class ItemLocalDataSourceImpl<TEntity extends BaseEntity> extends AppLocalDataSourceImpl<TEntity> implements ItemLocalDataSource<TEntity> {
  ItemLocalDataSourceImpl({
    required super.boxName,
    super.dependenciesAppHiveAdapters = const [],
  });

  @override
  Future<void> deleteByIdsWithRelatedMedias({
    required List<String> ids,
  }) async {
    try {
      final items = await where(
        predicate: (element) {
          final idCondition = ids.contains(
            element.id,
          );

          return idCondition;
        },
      );

      final medias = await _getEntitiesRelatedImagesMedias(
        entities: items,
      );

      final mediasIds = medias
          .map(
            (element) => element.id,
          )
          .toList();

      final mediasPaths = await MediasUtils.getMediasPaths(
        mediasIds: mediasIds,
      );

      for (var mediaPath in mediasPaths) {
        await AppFileUtils.deleteFile(
          mediaPath,
        );
      }

      await MediasUtils.deleteMediasPaths(
        mediasIds: mediasIds,
      );

      await deleteAll(
        keys: ids,
      );
    } catch (exception) {
      throw LocalException(
        message: exception.toString(),
      );
    }
  }

  @override
  Future<List<MediaEntity>> getRelatedImagesMedias({
    required String subjectId,
  }) async {
    try {
      final items = await getItemsBySubjectId(
        subjectId: subjectId,
      );

      final medias = await _getEntitiesRelatedImagesMedias(
        entities: items,
      );

      return medias;
    } catch (exception) {
      throw LocalException(
        message: exception.toString(),
      );
    }
  }

  @override
  Future<List<TEntity>> getItemsBySubjectId({
    required String subjectId,
  }) async {
    try {
      final items = await where(
        predicate: (element) {
          final subjectIdCondition = element is HasSubjectIdEntity && element.getSubjectId() == subjectId;

          return subjectIdCondition;
        },
      );

      return items;
    } catch (exception) {
      throw LocalException(
        message: exception.toString(),
      );
    }
  }

  Future<List<MediaEntity>> _getEntitiesRelatedImagesMedias({
    required List<TEntity> entities,
  }) async {
    try {
      final itemsWithMedias = entities.whereType<HasImageMediaEntity>().toList();

      final medias = itemsWithMedias
          .expand(
            (element) => element.images,
          )
          .where(
            (element) => element != null,
          )
          .cast<MediaEntity>()
          .toList();

      return medias;
    } catch (exception) {
      throw LocalException(
        message: exception.toString(),
      );
    }
  }
}
