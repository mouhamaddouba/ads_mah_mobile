import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/product.dart';
import '../repositories/products_repository.dart';

class ProductsGetAllUseCase extends UseCase<DataState<List<Product>>, Params> {
  final ProductsRepository _repository;

  ProductsGetAllUseCase({
    required ProductsRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<List<Product>>>> call(
    Params params,
  ) {
    return _repository.getAll(
      pageSize: params.pageSize,
      pageNumber: params.pageNumber,
      withPaging: params.withPaging,
      search: params.search,
      includeStore: params.includeStore,
      shouldCalcDeliveryInfo: params.shouldCalcDeliveryInfo,
      storeId: params.storeId,
      storeBranchId: params.storeBranchId,
      onlyWithoutStore: params.onlyWithoutStore,
      categoriesIds: params.categoriesIds,
      longitude: params.longitude,
      latitude: params.latitude,
      isFavorite: params.isFavorite,
    );
  }
}

class Params {
  final int pageSize;
  final int pageNumber;
  final bool withPaging;
  final String? search;
  final bool includeStore;
  final bool shouldCalcDeliveryInfo;
  final String? storeId;
  final String? storeBranchId;
  final bool onlyWithoutStore;
  final String? categoriesIds;
  final double? longitude;
  final double? latitude;
  final bool? isFavorite;

  Params({
    required this.pageSize,
    required this.pageNumber,
    required this.withPaging,
    required this.search,
    required this.includeStore,
    required this.shouldCalcDeliveryInfo,
    required this.storeId,
    required this.storeBranchId,
    required this.onlyWithoutStore,
    required this.categoriesIds,
    required this.longitude,
    required this.latitude,
    required this.isFavorite,
  });
}
