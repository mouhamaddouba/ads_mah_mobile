import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/product.dart';
import '../repositories/products_repository.dart';

class ProductGetUseCase extends UseCase<DataState<Product>, Params> {
  final ProductsRepository _repository;

  ProductGetUseCase({
    required ProductsRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Product>>> call(
    Params params,
  ) {
    return _repository.get(
      id: params.id,
      storeId: params.storeId,
      storeBranchId: params.storeBranchId,
      includeStore: params.includeStore,
      shouldCalcDeliveryInfo: params.shouldCalcDeliveryInfo,
      longitude: params.longitude,
      latitude: params.latitude,
    );
  }
}

class Params {
  final String id;
  final String? storeId;
  final String? storeBranchId;
  final bool includeStore;
  final bool shouldCalcDeliveryInfo;
  final double? longitude;
  final double? latitude;

  Params({
    required this.id,
    required this.storeId,
    required this.storeBranchId,
    required this.includeStore,
    required this.shouldCalcDeliveryInfo,
    required this.longitude,
    required this.latitude,
  });
}
