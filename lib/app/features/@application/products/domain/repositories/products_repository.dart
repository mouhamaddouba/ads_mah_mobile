import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';

import '../entities/product.dart';

abstract class ProductsRepository {
  Future<Either<Failure, DataState<Product>>> get({
    required String id,
    required String? storeId,
    required String? storeBranchId,
    required bool includeStore,
    required bool shouldCalcDeliveryInfo,
    required double? longitude,
    required double? latitude,
  });

  Future<Either<Failure, DataState<List<Product>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required bool includeStore,
    required bool shouldCalcDeliveryInfo,
    required String? storeId,
    required String? storeBranchId,
    required bool onlyWithoutStore,
    required String? categoriesIds,
    required double? longitude,
    required double? latitude,
    required bool? isFavorite,

  });
}
