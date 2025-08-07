abstract class AppLocalDataSource<T> {
  Future<void> save({
    required T item,
    bool withUpdatedAtDate = true,
  });

  Future<void> saveAll({
    required List<T> dataList,
    bool withUpdatedAtDate = true,
    bool shouldOpenBox = true,
    bool shouldCloseBox = true,
  });

  Future<void> delete({
    required String id,
  });

  Future<void> deleteAll({
    required List<String> keys,
  });

  Future<T> get({
    required String id,
  });

  Future<List<T>> getAll({
    bool Function(T element)? predicate,
    int Function(T a, T b)? compare,
    bool withOrderByCreatedAt = false,
    bool withOrderByUpdatedAt = false,
    bool withOrderDisplayOrder = false,
    bool isAsc = true,
    int? limit,
  });

  Future<List<T>> where({
    required bool Function(T element) predicate,
  });

  Future<T?> firstWhereOrNull({
    required bool Function(T element) predicate,
  });

  Future<int> clear();

  Future<void> openBox();

  Future<void> closeBox();

  Future<void> openDependenciesBoxes();

  Future<void> closeDependenciesBoxes();
}
