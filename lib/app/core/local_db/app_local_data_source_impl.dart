import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/base_entity.dart';
import 'package:hive/hive.dart';

import 'app_local_data_source.dart';
import 'hive/app_hive_adapter_enum.dart';
import 'hive/utils/app_hive_utils.dart';
import 'hive/values/constants/app_hive_constants.dart';

class AppLocalDataSourceImpl<T extends BaseEntity> implements AppLocalDataSource<T> {
  static const _tag = 'Hive =======================================> ';

  final String boxName;
  final AppHiveAdapterEnum appHiveAdapter;
  final List<AppHiveAdapterEnum> dependenciesAppHiveAdapters;

  Box<T> get box => Hive.box<T>(
        boxName,
      );

  AppLocalDataSourceImpl({
    required String boxName,
    this.dependenciesAppHiveAdapters = const [],
  })  : boxName = AppHiveUtils.getBoxName(
          prefix: AppHiveConstants.prefix,
          name: boxName,
          suffix: AppHiveConstants.suffix,
        ),
        appHiveAdapter = AppHiveAdapterEnum.fromBoxName(
          boxName: boxName,
        );

  @override
  Future<void> save({
    required T item,
    bool withUpdatedAtDate = true,
  }) async =>
      await _execute(
        operationCallback: () async {
          if (withUpdatedAtDate) {
            item.updatedAt = DateTime.now().toUtc();
          }

          await box.put(
            item.id,
            item,
          );
        },
        errorLogMessage: 'Error occurred during the "save" operation in the box for $T',
        errorExceptionMessage: 'Error occurred during the "save" operation',
      );

  @override
  Future<void> saveAll({
    required List<T> dataList,
    bool withUpdatedAtDate = true,
    bool shouldOpenBox = true,
    bool shouldCloseBox = true,
  }) async =>
      await _execute(
        shouldOpenBox: shouldOpenBox,
        shouldCloseBox: shouldCloseBox,
        operationCallback: () async {
          if (dataList.isEmpty) {
            return;
          }

          final dataMap = <String, T>{};

          for (final T item in dataList) {
            if (withUpdatedAtDate) {
              item.updatedAt = DateTime.now().toUtc();
            }

            dataMap[item.id] = item;
          }

          await box.putAll(
            dataMap,
          );
        },
        errorLogMessage: 'Error occurred during the "saveAll" operation in the box for $T',
        errorExceptionMessage: 'Error occurred during the "saveAll" operation',
      );

  @override
  Future<void> delete({
    required String? id,

    /// If it does not exist, nothing happens
  }) async =>
      await _execute(
        operationCallback: () async {
          await box.delete(
            id,
          );
        },
        errorLogMessage: 'Error occurred during the "delete" operation in the box for $T',
        errorExceptionMessage: 'Error occurred during the "delete" operation',
      );

  @override
  Future<void> deleteAll({
    required List<String> keys,
  }) async =>
      await _execute(
        operationCallback: () async {
          await box.deleteAll(
            keys,
          );
        },
        errorLogMessage: 'Error occurred during the "deleteAll" operation in the box for $T',
        errorExceptionMessage: 'Error occurred during the "deleteAll" operation',
      );

  @override
  Future<T> get({
    required String id,
  }) async =>
      await _execute(
        operationCallback: () async {
          final data = box.get(
            id,
          );

          if (data == null) {
            throw LocalException(
              message: '$T ${T.runtimeType} not in the box. get',
            );
          }

          return data;
        },
        errorLogMessage: 'Error occurred during the "get" operation in the box for $T',
        errorExceptionMessage: 'Error occurred during the "get" operation',
      );

  @override
  Future<List<T>> getAll({
    bool Function(T entity)? predicate,
    int Function(T a, T b)? compare,
    bool withOrderByCreatedAt = false,
    bool withOrderByUpdatedAt = false,
    bool withOrderDisplayOrder = false,
    bool isAsc = true,
    int? limit,
  }) async =>
      await _execute(
        operationCallback: () async {
          final List<T> data;

          if (predicate != null) {
            data = box
                .toMap()
                .values
                .where(
                  predicate,
                )
                .toList()
                .cast<T>();
          } else {
            data = box.toMap().values.toList().cast<T>();
          }

          if (compare != null) {
            data.sort(
              compare,
            );
          } else {
            if (withOrderDisplayOrder) {
              data.sort(
                (T a, T b) {
                  if (isAsc) {
                    return a.displayOrder.compareTo(
                      b.displayOrder,
                    );
                  }

                  if (!isAsc) {
                    return b.displayOrder.compareTo(
                      a.displayOrder,
                    );
                  }

                  return 0;
                },
              );
            }

            if (withOrderByCreatedAt) {
              data.sort(
                (T a, T b) {
                  if (isAsc) {
                    return a.createdAt.compareTo(
                      b.createdAt,
                    );
                  }

                  if (!isAsc) {
                    return b.createdAt.compareTo(
                      a.createdAt,
                    );
                  }

                  return 0;
                },
              );
            }

            if (withOrderByUpdatedAt) {
              data.sort(
                (T a, T b) {
                  if (a.updatedAt == null && b.updatedAt == null) {
                    return 0;
                  }

                  if (b.updatedAt == null) {
                    return 1;
                  }

                  if (a.updatedAt == null) {
                    return -1;
                  }

                  if (isAsc) {
                    return a.updatedAt!.compareTo(
                      b.updatedAt!,
                    );
                  }

                  if (!isAsc) {
                    return b.updatedAt!.compareTo(
                      a.updatedAt!,
                    );
                  }

                  return 0;
                },
              );
            }
          }

          return limit != null
              ? data
                  .take(
                    limit,
                  )
                  .toList()
              : data;
        },
        errorLogMessage: 'Error occurred during the "getAll" operation in the box for $T',
        errorExceptionMessage: 'Error occurred during the "getAll" operation',
      );

  @override
  Future<List<T>> where({
    required bool Function(T entity) predicate,
  }) async =>
      await _execute(
        operationCallback: () async {
          final data = box.values.where(
            predicate,
          );

          return data.toList();
        },
        errorLogMessage: 'Error occurred during the "where" operation in the box for $T',
        errorExceptionMessage: 'Error occurred during the "where" operation',
      );

  @override
  Future<T?> firstWhereOrNull({
    required bool Function(T entity) predicate,
  }) async =>
      await _execute(
        operationCallback: () async {
          final data = box.toMap().values.where(
                predicate,
              );

          final dataList = data.toList();

          return dataList.isNotEmpty ? dataList.first : null;
        },
        errorLogMessage: 'Error occurred during the "firstWhereOrNull" operation in the box for $T',
        errorExceptionMessage: 'Error occurred during the "firstWhereOrNull" operation',
      );

  @override
  Future<int> clear() async => await _execute(
        operationCallback: () async {
          return await box.clear();
        },
        errorLogMessage: 'Error occurred during the "clear" operation in the box for $T',
        errorExceptionMessage: 'Error occurred during the "clear" operation',
      );

  Future<HiveList<T>> getHiveEntities({
    required List<T> entities,
  }) async {
    final entitiesToStore = entities;

    await openBox();

    await saveAll(
      dataList: entitiesToStore,
      shouldOpenBox: false,
      shouldCloseBox: false,
    );

    final hiveList = HiveList<T>(
      box,
      objects: entitiesToStore,
    );

    await closeBox();

    return hiveList;
  }

  @override
  Future<void> openBox() async {
    await AppHiveUtils.openBox<T>(
      appHiveAdapter: appHiveAdapter,
      encryptionCipher: AppHiveConstants.encryptionCipher,
      path: AppHiveConstants.path,
      prefix: AppHiveConstants.prefix,
      suffix: AppHiveConstants.suffix,
    );
  }

  @override
  Future<void> closeBox() async {
    if (box.isOpen) {
      await box.close();
    }
  }

  @override
  Future<void> openDependenciesBoxes() async {
    if (dependenciesAppHiveAdapters.isEmpty) {
      return;
    }

    await AppHiveUtils.openBoxes(
      appHiveAdapters: dependenciesAppHiveAdapters,
      encryptionCipher: AppHiveConstants.encryptionCipher,
      path: AppHiveConstants.path,
      prefix: AppHiveConstants.prefix,
      suffix: AppHiveConstants.suffix,
    );

    // for (final appHiveAdapter in dependenciesAppHiveAdapters) {
    //   await AppHiveUtils.openBox(
    //     appHiveAdapter: appHiveAdapter,
    //     encryptionCipher: AppHiveConstants.encryptionCipher,
    //     path: AppHiveConstants.path,
    //     prefix: AppHiveConstants.prefix,
    //     suffix: AppHiveConstants.suffix,
    //   );
    // }
  }

  @override
  Future<void> closeDependenciesBoxes() async {
    if (dependenciesAppHiveAdapters.isEmpty) {
      return;
    }

    for (final appHiveAdapter in dependenciesAppHiveAdapters) {
      await AppHiveUtils.closeBox(
        appHiveAdapter: appHiveAdapter,
        encryptionCipher: AppHiveConstants.encryptionCipher,
        path: AppHiveConstants.path,
        prefix: AppHiveConstants.prefix,
        suffix: AppHiveConstants.suffix,
      );
    }
  }

  Future<dynamic> _execute({
    bool shouldOpenBox = true,
    bool shouldCloseBox = true,
    required Future<dynamic> Function() operationCallback,
    required String errorLogMessage,
    required String errorExceptionMessage,
  }) async {
    try {
      if (shouldOpenBox) {
        await openBox();
        await openDependenciesBoxes();
      }

      final result = await operationCallback.call();

      if (shouldCloseBox) {
        await closeDependenciesBoxes();
        await closeBox();
      }

      return result;
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        message: errorLogMessage,
        tag: _tag,
        exception: exception,
        stackTrace: stackTrace,
      );

      throw LocalException(
        message: '$errorExceptionMessage: $exception',
      );
    }
  }
}
